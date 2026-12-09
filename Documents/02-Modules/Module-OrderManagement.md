---

title: ماژول مدیریت سفارشات

project: JCG-Core

module: OrderManagement

status: طراحی شده

tags: [module, order, sales, core]

---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# 📋 ماژول مدیریت سفارشات (Order Management)

## اهمیت ماژول
این ماژول **نقطه ورود** کلیه عملیات کسب‌وکار است. هر سفارشی که از مشتری دریافت می‌شود، از این ماژول وارد سیستم شده و به سایر ماژول‌ها (انبار، تولید، تحویل) ارجاع می‌شود. کیفیت طراحی این ماژول، مستقیماً بر کارایی کل سیستم تأثیر می‌گذارد.

## موجودیت‌های اصلی (Entities)

### Order (سفارش)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderNumber | string | شماره سفارش (مثل 906-1403) |
| CustomerId | int | شناسه مشتری |
| OrderDate | datetime | تاریخ ثبت سفارش |
| Status | enum | Standby/PendingApproval/Approved/InProcess/Hold/Done/Deliver*/Cancelled |
| ApprovalDate | datetime? | تاریخ تأیید نهایی (مبنای محاسبه زمان تولید) |
| TotalQuantity | int | تعداد کل محصول نهایی (پس از برش) |
| RequiresSupervisor | bool | نیاز به حضور ناظر مشتری در چاپ |
| SupervisorScheduledAt | datetime? | زمان برنامه‌ریزی شده برای حضور ناظر |
| SupervisorNotified | bool | آیا اطلاع‌رسانی به ناظر انجام شده؟ |
| Notes | string | توضیحات کلی سفارش |
| CreatedByUserId | int | کاربر ثبت‌کننده |
| CreatedAt | datetime | تاریخ ایجاد |
| LastModifiedAt | datetime | آخرین تغییر |

### OrderLine (سطرهای سفارش - برای پشتیبانی از چند نوع کاغذ)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش والد |
| LineNumber | int | شماره سطر |
| PaperTypeId | int | نوع کاغذ (پشت توسی، گلاسه، ...) |
| PaperBrandId | int | برند کاغذ |
| RawWidth | decimal | عرض خام کاغذ ورودی به انبار (مثلاً 90) |
| RawHeight | decimal | طول خام کاغذ ورودی به انبار (مثلاً 70) |
| CutWidth | decimal | عرض پس از برش (مثلاً 45) |
| CutHeight | decimal | طول پس از برش (مثلاً 70) |
| RawQuantity | int | تعداد ورق خام مورد نیاز |
| CutQuantity | int | تعداد محصول نهایی پس از برش |
| PaperGrammage | int | گرماژ کاغذ (مثلاً 185 گرم) |
| AssignedZincId | int? | شناسه زینک اختصاص‌یافته |
| AssignedMoldId | int? | شناسه قالب اختصاص‌یافته (در صورت نیاز) |

### OrderProcess (مراحل پردازش سفارش)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش |
| StepType | enum | Printing/Lamination/UV/Letterpress/Cutting/Packing |
| StepOrder | int | ترتیب مرحله |
| Status | enum | Pending/Start/InProcess/InVerify/Done/Reject |
| StartedAt | datetime? | زمان شروع |
| CompletedAt | datetime? | زمان تکمیل |
| VerifiedByUserId | int? | کاربر تأییدکننده |
| RejectedAt | datetime? | زمان رد |
| RejectReason | string | دلیل رد |

### OrderComment (کامنت‌ها و یادداشت‌ها)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش |
| UserId | int | نویسنده کامنت |
| CommentText | string | متن کامنت |
| CreatedAt | datetime | تاریخ ثبت |
| IsSystemGenerated | bool | آیا سیستمی است (مثل تغییر وضعیت خودکار) |

### OrderStatusLog (تاریخچه تغییرات وضعیت)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش |
| FromStatus | enum | وضعیت قبلی |
| ToStatus | enum | وضعیت جدید |
| ChangedByUserId | int | کاربر تغییردهنده |
| ChangedAt | datetime | زمان تغییر |
| Reason | string | دلیل تغییر |

## نمودار حالت
> ارجاع: [نمودار حالت سفارش](../03-Diagrams/Order-State-Diagram.md)

## قوانین تجاری (Business Rules)

### BR-ORD-01: بررسی موجودی قبل از ثبت
```
BEFORE InsertOrder CHECK CustomerInventory.Paper >= RequiredQuantity CHECK ZincAsset.Status IN (New, Archived, Used) IF NOT EXISTS THEN SetOrderStatus(PendingApproval) SetHoldReason("نقص مواد اولیه")
```

### BR-ORD-02: محاسبه تاریخ شروع تولید

```
Order.ApprovalDate = The exact datetime when Status changes from PendingApproval → Approved
```


### BR-ORD-03: جلوگیری از ورود به تولید بدون تأیید

```
IF Order.Status != Approved THEN BlockProductionStart() ShowError("سفارش هنوز تأیید نشده و مواد اولیه ناقص است")
```

### BR-ORD-04: پشتیبانی از چند سطر کاغذ

```
Order can have 1 to N OrderLines Each OrderLine can have different:
- PaperType
- PaperBrand
- RawSize (Width x Height)
- CutSize (Width x Height)
- Quantity But all lines share the same:
- Customer
- Zinc/Mold
- Final product specifications
```

### BR-ORD-05: محدودیت رنگ‌ها
```
IF ColorCount > 5 THEN ShowError("حداکثر ۵ رنگ قابل ثبت است (۴ رنگ اصلی + ۱ رنگ ساختگی)")

IF HasSpecialColor (مثل طلا، نقره) THEN ColorCount = BaseColors + 1
```

### BR-ORD-06: زمان‌بندی ناظر مشتری
```
IF Order.RequiresSupervisor = true THEN WHEN ProductionManager schedules Printing step: CalculateEstimatedPrintTime() NotifyCustomer(SupervisorScheduledAt) SetOrder.SupervisorNotified = true
```


## عملیات اصلی (Use Cases)

### UC-ORD-01: ثبت سفارش جدید
- **Actor**: منشی / اپراتور ثبت سفارش
- **Precondition**: مشتری در سیستم تعریف شده
- **Flow**:
  1. منشی فرم ثبت سفارش را باز می‌کند
  2. اطلاعات مشتری را انتخاب می‌کند
  3. سیستم موجودی انبار امانی مشتری را نمایش می‌دهد
  4. منشی سطرهای کاغذ را اضافه می‌کند (یک یا چند سطر)
  5. برای هر سطر: نوع، برند، ابعاد خام، ابعاد برش، گرماژ، تعداد
  6. زینک/قالب مورد نیاز انتخاب می‌شود (از آرشیو یا سفارش ساخت جدید)
  7. پارامترهای چاپ ثبت می‌شود:
     - تعداد رنگ (۱ تا ۵)
     - رنگ ساختگی (در صورت وجود)
     - ورنی (دارد/ندارد)
  8. پارامترهای سلفون:
     - نوع (مات/براق)
     - چسب (گرم/سرد/حرارتی/ندارد)
  9. پارامترهای UV (دارد/ندارد)
  10. پارامترهای لترپرس:
      - تیغ کامل / نیم‌تیغ / برجسته / تیغ و برجسته / ندارد
  11. پارامترهای دایکات و قالب (در صورت نیاز)
  12. پارامترهای بسته‌بندی
  13. نیاز به ناظر مشتری؟ (بله/خیر)
  14. سیستم بررسی می‌کند:
      - آیا مقوای کافی در انبار مشتری موجود است؟
      - آیا زینک سالم و در دسترس است؟
  15. اگر همه تأمین بود → وضعیت: `Approved`
  16. اگر ناقص بود → وضعیت: `PendingApproval`
  17. سفارش ثبت و شماره سفارش تولید می‌شود
  18. دستور کار پرینت گرفته می‌شود (سه نسخه: برشکار، مدیر تولید، بایگانی)

### UC-ORD-02: تغییر وضعیت سفارش
- **Actor**: سیستم / مدیر تولید / منشی
- **Precondition**: سفارش در وضعیت معتبر
- **Flow**:
  1. کاربر یا سیستم درخواست تغییر وضعیت می‌دهد
  2. سیستم ماتریس انتقال مجاز را بررسی می‌کند
  3. در صورت مجاز بودن، وضعیت تغییر می‌کند
  4. تغییر در `OrderStatusLog` ثبت می‌شود
  5. نوتیفیکیشن به کاربران مرتبط ارسال می‌شود

### UC-ORD-03: افزودن کامنت به سفارش
- **Actor**: هر کاربر مجاز
- **Flow**:
  1. کاربر سفارش را باز می‌کند
  2. در بخش کامنت‌ها، متن را وارد می‌کند
  3. کامنت با تاریخ و نام کاربر ثبت می‌شود
  4. سایر کاربران می‌توانند کامنت را ببینند

### UC-ORD-04: زمان‌بندی حضور ناظر
- **Actor**: مدیر تولید
- **Precondition**: سفارش `Approved` است و `RequiresSupervisor = true`
- **Flow**:
  1. مدیر تولید زمان شروع چاپ را برنامه‌ریزی می‌کند
  2. سیستم ساعت تقریبی حضور ناظر را محاسبه می‌کند
  3. پیامک/ایمیل به مشتری ارسال می‌شود
  4. در سفارش ثبت می‌شود: `SupervisorScheduledAt`

## صفحات UI پیشنهادی

1. **داشبورد سفارشات**: نمایش کلی سفارشات با کد رنگی وضعیت
2. **لیست سفارشات**: با فیلتر بر اساس مشتری، وضعیت، تاریخ
3. **فرم ثبت سفارش**: فرم چندمرحله‌ای با اعتبارسنجی
4. **کارتابل سفارش**: جزئیات کامل + تاریخچه + کامنت‌ها
5. **گزارش سفارشات در انتظار تأیید**: برای پیگیری تأمین مواد
6. **گزارش سفارشات فعال**: برای مدیر تولید
7. **پرینت دستور کار**: فرمت استاندارد برای چاپ در سه نسخه

## فیلدهای پارامترهای سفارش (خلاصه)

### مشخصات مشتری
- نام مشتری (از لیست مشتریان)
- کد مشتری
- شماره تماس

### مشخصات کاغذ/مقوا (چند سطره)
- نوع کاغذ (پشت توسی، گلاسه، ...)
- برند کاغذ
- ابعاد خام (طول × عرض) - سایز ورودی به انبار
- ابعاد برش (طول × عرض) - سایز نهایی محصول
- گرماژ (گرم)
- تعداد ورق خام
- تعداد محصول نهایی (پس از برش)

### مشخصات چاپ
- زینک (انتخاب از آرشیو یا سفارش ساخت)
- تعداد رنگ (۱ تا ۵)
- رنگ ساختگی (طلا، نقره، ...)
- ورنی (دارد/ندارد)
- نوع زینک (دو ورقی 50×70 / چهار ورقی 100×70)

### مشخصات سلفون
- نوع سلفون (مات / براق)
- نوع چسب (گرم / سرد / حرارتی / ندارد)

### مشخصات تکمیلی
- UV (دارد/ندارد)
- لترپرس:
  - تیغ کامل (برش کامل)
  - نیم‌تیغ (مثل لیبل)
  - برجسته
  - تیغ و برجسته (همزمان)
  - ندارد
- دایکات (دارد/ندارد)
- قالب (انتخاب از آرشیو یا سفارش ساخت)
- بسته‌بندی (توضیحات)

### زمان‌بندی
- نیاز به ناظر مشتری (بله/خیر)
- زمان تقریبی حضور ناظر

## ارجاعات
- نمودار حالت سفارش: [نمودار حالت سفارش](../03-Diagrams/Order-State-Diagram.md)
- فلوچارت ثبت سفارش: [فلوچارت ثبت سفارش](../03-Diagrams/Order-Registration-Flow.md)
- ماژول انبار: [IDX-INV-Overview](../Modules/Inventory/IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../Modules/ZincLifecycle/IDX-ZNC-Overview.md)
- ماژول تولید: [IDX-PRD-Overview](../Modules/Production/IDX-PRD-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../ADR-Root-Proposed-Changes.md)