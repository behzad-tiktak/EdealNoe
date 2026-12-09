---
doc_type: business_logic
status: draft
summary: قوانین تجاری ماژول چرخه حیات زینک و قالب (ZNC) — قفل‌ها، انتقال‌های مجاز وضعیت، و سناریوهای خرابی
tags:
  - business-rules
  - domain
  - zinc-lifecycle
domain: zinc-lifecycle
created: 2026-12-04
updated: 2026-12-04
author: Team Leader
security_classification: internal
related_documents:
  - "[راهنمای ماژول زینک](../IDX-ZNC-Overview.md)"
  - "[موجودیت ZincAsset](ZNC-DOM-001-Zinc-Asset-Entity.md)"
  - "[تاریخچه حرکات زینک](ZNC-DOM-002-Zinc-Movement-Log.md)"
  - "[نمودار حالت زینک](ZNC-DIA-001-Zinc-State-Diagram.md)"
aliases:
  - قوانین تجاری زینک
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">

# قوانین تجاری چرخه حیات زینک و قالب (ZNC)

## حالت‌های مجاز برای زینک و قالب

| حالت | توضیح | قابل استفاده در سفارش؟ |
|-------|--------|--------------------------|
| `New` | تازه ثبت شده (از مشتری یا ساخت داخل) | ✅ بله |
| `Archived` | سالم در انبار آرشیو | ✅ بله |
| `InProduction` | در حال استفاده در خط تولید | ❌ (قفل شده) |
| `Used` | کارکرده سالم - بازگشته به انبار | ✅ بله |
| `Damaged` | خراب - نیاز به تعیین تکلیف | ❌ **قفل سیستمی** |
| `Scrap` | اسقاط - خارج شده از چرخه | ❌ **قفل سیستمی** |

## انتقال‌های مجاز وضعیت (State Transitions)

| از | به | شرط | توضیح |
|----|----|-----|--------|
| New | Archived | تأیید سلامت | ورود به انبار |
| New | Damaged | خرابی در بدو ورود | در زمان ثبت اولیه |
| Archived | InProduction | خروج برای تولید | دستور مدیر تولید |
| Archived | Scrap | اسقاط توسط مدیر | اسقاط مدنظر |
| InProduction | Used | پایان تولید، سالم | بازگشت به انبار |
| InProduction | Damaged | خرابی در حین تولید | ایجاد تسک أمور مشتریان |
| Used | InProduction | استفاده مجدد در سفارش جدید |انتخاب از آرشیو |
| Used | Scrap | اسقاط | تصمیم مدیر |
| Used | [*] | تحویل به مشتری | خروج دائم از سیستم |
| Damaged | Scrap | تصمیم به اسقاط | تایید مشتری |
| Damaged | [*] | تحویل به مشتری | برای تعیین تکلیف خارج |
| Scrap | [*] | پایان چرخه | |

## قفل‌های سیستمی (System Locks)

### قفل ۱: جلوگیری از انتخاب زینک خراب

```csharp
IF Zinc.Status IN ('Damaged', 'Scrap')
THEN BlockOrderAssignment()
     ShowError("⛔ زینک انتخابی در وضعیت غیرقابل استفاده است")
```

### قفل ۲: جلوگیری از حضور همزمان زینک در دو مکان

```csharp
IF Zinc.CurrentLocation IS NOT NULL
THEN BlockNewAssignment()
     ShowError("زینک در حال حاضر در [مکان] قرار دارد")
```

### قفل ۳: الزام به ثبت وضعیت پس از بازگشت از تولید

```csharp
IF Zinc.WasInProduction = 1 AND Zinc.ReturnedToWarehouse = 1
THEN REQUIRE PhysicalStatusCheck('New', 'Used', 'Damaged')
```

### قفل ۴: اطلاع‌رسانی خودکار عند خرابی

```csharp
IF Zinc.Status CHANGED TO 'Damaged'
THEN CreateTask(CustomerService, "تعیین تکلیف زینک خراب")
     NotifyRelatedOrder("تولید متوقف شد")
```

## سناریوی خرابی زینک در حین تولید

```text
اپراتور چاپ → گزارش خرابی زینک → سیستم
      → سیستم تغییر وضعیت سفارش به Hold
      → سیستم تغییر وضعیت زینک به Damaged
      → سیستم نوتیفیکیشن به مدیر تولید
      → سیستم تسک برای امور مشتریان
      → امور مشتریان تماس با مشتری
      → مشتری تصمیم می‌گیرد:
        - زینک جدید می‌آورد → ثبت زینک جدید (New) → سفارش به Approved بازمی‌گردد
        - زینک جایگزین از آرشیو → انتخاب زینک جایگزین → سفارش به Approved بازمی‌گردد
        - سفارش را لغو می‌کند → لغو سفارش → وضعیت Cancelled
```

## ارجاعات

- [نمودار حالت زینک](ZNC-DIA-001-Zinc-State-Diagram.md)
- [ماژول سفارشات](../../OrderManagement/IDX-ORD-Overview.md)
- [ماژول تولید](../../Production/IDX-PRD-Overview.md)