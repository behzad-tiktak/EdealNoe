---
doc_type: guide
status: draft
summary: راهنمای ماژول چرخه حیات زینک و قالب (ZNC) — تعریف موجودیت‌ها، قوانین تجاری، و حالت‌های مجاز
tags:
  - module
  - zinc
  - mold
  - lifecycle
domain: zinc-lifecycle
created: 2026-12-04
updated: 2026-12-04
author: Team Leader
security_classification: internal
related_documents:
  - "[راهنمای ماژول‌ها](../../IDX-Modules-Overview.md)"
  - [موجودیت ZincAsset](Knowledge-Base/ZNC-DOM-001-Zinc-Asset-Entity.md)
  - [تاریخچه حرکات زینک](Knowledge-Base/ZNC-DOM-002-Zinc-Movement-Log.md)
  - [قوانین تجاری زینک](Knowledge-Base/ZNC-BIZ-001-Business-Rules.md)
aliases:
  - ماژول زینک و قالب
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# چرخه حیات زینک و قالب (Zinc Lifecycle)

**توکن:** `ZNC`
**نقش:** ماژول کسب‌وکار (Vertical Module) — مدیریت چرخه حیات زینک و قالب امانی مشتری

## اهمیت ماژول

این ماژول یکی از **حیاتی‌ترین** بخش‌های سیستم است، زیرا:

- زینک و قالب **سرمایه امانی مشتری** نزد شرکت هستند
- گم شدن یا خرابی آن‌ها می‌تواند منجر به اختلافات مالی شود
- ردیابی دقیق آن‌ها برای جلوگیری از استفاده اشتباه ضروری است

## موجودیت‌های اصلی (Entities)

### ZincAsset (زینک/قالب)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| Code | string | کد یکتا (مثل Z-1403-00123) |
| Type | enum | Zinc / Mold |
| OwnerCustomerId | int | شناسه مشتری صاحب |
| Size | enum | TwoSheet (50x70) / FourSheet (100x70) |
| ColorCount | int | تعداد رنگ (۱ تا ۵) |
| Status | enum | New/Archived/InProduction/Used/Damaged/Scrap |
| CurrentLocation | string | محل فعلی (انبار/خط تولید/...) |
| CurrentOrderId | int? | سفارش فعلی که در آن استفاده می‌شود |
| CreatedAt | datetime | تاریخ ثبت |
| LastStatusChangeAt | datetime | آخرین تغییر وضعیت |

### ZincMovementLog (تاریخچه حرکات)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| ZincId | int | شناسه زینک |
| FromStatus | enum | وضعیت قبلی |
| ToStatus | enum | وضعیت جدید |
| FromLocation | string | محل قبلی |
| ToLocation | string | محل جدید |
| RelatedOrderId | int? | سفارش مرتبط |
| ChangedByUserId | int | کاربر تغییردهنده |
| ChangedAt | datetime | زمان تغییر |
| Notes | string | توضیحات |

## نمودار حالت

> ارجاع: [ZNC-DIA-001-Zinc-State-Diagram](Knowledge-Base/ZNC-DIA-001-Zinc-State-Diagram.md)

## قوانین تجاری (Business Rules)

### BR-ZNC-01: قفل انتخاب زینک خراب

```csharp
IF Zinc.Status IN (Damaged, Scrap) THEN BlockOrderAssignment()
ShowError("⛔ زینک انتخابی در وضعیت غیرقابل استفاده است")
```

### BR-ZNC-02: قفل حضور همزمان در دو مکان

```csharp
IF Zinc.CurrentLocation IS NOT NULL THEN BlockNewAssignment()
ShowError("زینک در حال حاضر در [مکان] قرار دارد")
```

### BR-ZNC-03: الزام بررسی فیزیکی پس از بازگشت

```csharp
IF Zinc.WasInProduction AND Zinc.ReturnedToWarehouse THEN REQUIRE PhysicalStatusCheck(New, Used, Damaged)
```

### BR-ZNC-04: اطلاع‌رسانی خودکار خرابی

```csharp
IF Zinc.Status CHANGED TO Damaged THEN CreateTask(CustomerService, "تعیین تکلیف زینک خراب")
NotifyRelatedOrder("تولید متوقف شد")
```

## عملیات اصلی (Use Cases)

### UC-ZNC-01: ثبت زینک جدید

- **Actor**: انباردار
- **Precondition**: مشتری زینک را تحویل داده
- **Flow**:
  1. انباردار فرم ثبت زینک را باز می‌کند
  2. اطلاعات زینک (نوع، ابعاد، تعداد رنگ، صاحب) وارد می‌شود
  3. سیستم کد یکتا تولید می‌کند
  4. وضعیت: `New`
  5. مدیر تولید تأیید می‌کند
  6. وضعیت: `Archived`

### UC-ZNC-02: خروج زینک برای تولید

- **Actor**: مدیر تولید
- **Precondition**: سفارش `Approved` است
- **Flow**:
  1. مدیر تولید سفارش را باز می‌کند
  2. زینک مورد نیاز را انتخاب می‌کند
  3. سیستم وضعیت زینک را بررسی می‌کند
  4. در صورت سلامت، دستور خروج صادر می‌شود
  5. وضعیت زینک: `In Production`
  6. انباردار تحویل فیزیکی می‌دهد

### UC-ZNC-03: بازگشت زینک از تولید

- **Actor**: مدیر تولید
- **Precondition**: تولید تمام شده
- **Flow**:
  1. مدیر تولید وضعیت فیزیکی زینک را بررسی می‌کند
  2. یکی از حالت‌ها را انتخاب می‌کند:
     - سالم/کارکرده → `Used`
     - خراب → `Damaged`
  3. انباردار تحویل فیزیکی می‌گیرد
  4. در صورت `Used`: ورود به آرشیو
  5. در صورت `Damaged`: ایجاد تسک امور مشتریان

### UC-ZNC-04: تحویل زینک به مشتری

- **Actor**: انباردار + مدیر
- **Precondition**: مشتری درخواست کرده
- **Flow**:
  1. مشتری درخواست کتبی می‌دهد
  2. مدیر تأیید می‌کند
  3. انباردار خروج را ثبت می‌کند
  4. امضای مشتری دریافت می‌شود
  5. زینک از سیستم خارج می‌شود

## صفحات UI پیشنهادی

1. **داشبورد زینک**: نمایش کلی وضعیت زینک‌ها
2. **لیست زینک‌ها**: با فیلتر بر اساس مشتری، وضعیت
3. **کارتابل زینک**: جزئیات یک زینک + تاریخچه کامل
4. **فرم ثبت زینک جدید**
5. **فرم تغییر وضعیت زینک**
6. **گزارش زینک‌های در دست مشتری**

## ارجاعات

- نمودار حالت: [ZNC-DIA-001-Zinc-State-Diagram](Knowledge-Base/ZNC-DIA-001-Zinc-State-Diagram.md)
- ماژول انبار: [IDX-INV-Overview](../Inventory/IDX-INV-Overview.md)
- ماژول سفارشات: [IDX-ORD-Overview](../OrderManagement/IDX-ORD-Overview.md)
- ماژول تولید: [IDX-PRD-Overview](../Production/IDX-PRD-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../../ADR-Root-Proposed-Changes.md)