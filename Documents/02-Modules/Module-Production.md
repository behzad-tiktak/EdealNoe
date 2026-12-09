---
title: ماژول مدیریت خط تولید (MES)
project: JCG-Core
module: Production
status: طراحی شده
tags: [module, production, mes, manufacturing]
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">

# 🏭 ماژول مدیریت خط تولید (Manufacturing Execution System)

## اهمیت ماژول
این ماژول **مغز متفکر** خط تولید است. تمام عملیات تولید از لحظه شروع تا پایان، با گزارش‌گیری دقیق ضایعات و بازدهی، در این ماژول مدیریت می‌شود. این ماژول پل ارتباطی بین سفارشات، انبار و محصول نهایی است.

## موجودیت‌های اصلی (Entities)

### ProductionOrder (سفارش تولید)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش والد |
| ProductionStartDate | datetime | تاریخ شروع تولید |
| ProductionEndDate | datetime? | تاریخ پایان تولید |
| Status | enum | Approved/InProcess/Hold/Done |
| ProductionManagerId | int | مدیر تولید مسئول |
| TotalInputQuantity | int | مقدار ورودی از انبار (WIP) |
| TotalOutputQuantity | int | مقدار تولید سالم |
| TotalWasteQuantity | int | مقدار ضایعات |
| WastePercentage | decimal | درصد ضایعات |
| Notes | string | توضیحات |

### ProductionStep (مراحل تولید)

| فیلد               | نوع       | توضیح                                              |
| ------------------ | --------- | -------------------------------------------------- |
| Id                 | int       | کلید اصلی                                          |
| ProductionOrderId  | int       | شناسه سفارش تولید                                  |
| StepType           | enum      | Printing/Lamination/UV/Letterpress/Cutting/Packing |
| StepName           | string    | نام مرحله (قابل تنظیم)                             |
| StepOrder          | int       | ترتیب مرحله                                        |
| Status             | enum      | Pending/Start/InProcess/InVerify/Done/Reject       |
| AssignedOperatorId | int?      | اپراتور مسئول                                      |
| WorkStationId      | int?      | ایستگاه کاری                                       |
| StartedAt          | datetime? | زمان شروع                                          |
| CompletedAt        | datetime? | زمان تکمیل                                         |
| VerifiedAt         | datetime? | زمان تأیید                                         |
| VerifiedByUserId   | int?      | تأییدکننده (مدیر تولید)                            |
| RejectedAt         | datetime? | زمان رد                                            |
| RejectReason       | string    | دلیل رد                                            |
| Notes              | string    | توضیحات                                            |

### ProductionStepLog (تاریخچه تغییرات مرحله)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| ProductionStepId | int | شناسه مرحله |
| FromStatus | enum | وضعیت قبلی |
| ToStatus | enum | وضعیت جدید |
| ChangedByUserId | int | کاربر تغییردهنده |
| ChangedAt | datetime | زمان تغییر (دقیقاً ساعت و دقیقه) |
| Notes | string | توضیحات |

### ProductionReport (گزارش تولید)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| ProductionOrderId | int | شناسه سفارش تولید |
| ReportDate | datetime | تاریخ گزارش |
| InputQuantity | int | مقدار ورودی (از WIP) |
| OutputQuantity | int | مقدار تولید سالم |
| WasteQuantity | int | مقدار ضایعات |
| WasteReason | string | علت ضایعات (از لیست) |
| WasteOwner | enum | Customer/Company (ضایعات با کیست) |
| Notes | string | توضیحات |
| ReportedByUserId | int | گزارش‌دهنده |

### WorkStation (ایستگاه کاری)


| فیلد       | نوع    | توضیح                        |
| ---------- | ------ | ---------------------------- |
| Id         | int    | کلید اصلی                    |
| Code       | string | کد ایستگاه                   |
| Name       | string | نام (چاپ، سلفون، UV، ...)    |
| StepType   | enum   | نوع مرحله‌ای که انجام می‌دهد |
| OperatorId | int?   | اپراتور مسئول                |
| IsActive   | bool   | فعال/غیرفعال                 |

### ProductionSchedule (برنامه‌ریزی تولید)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| ProductionOrderId | int | شناسه سفارش تولید |
| ScheduledStart | datetime | زمان برنامه‌ریزی شده شروع |
| ScheduledEnd | datetime | زمان برنامه‌ریزی شده پایان |
| Priority | int | اولویت (۱ = بالاترین) |
| IsSupervisorRequired | bool | نیاز به حضور ناظر مشتری |
| SupervisorScheduledAt | datetime? | زمان حضور ناظر |

## نمودار فرآیند
> ارجاع: [فلوچارت فرآیند تولید](../03-Diagrams/Production-Flow.md)

## قوانین تجاری (Business Rules)

### BR-PRD-01: شروع تولید فقط با سفارش تأیید شده

```
IF Order.Status != Approved THEN BlockProductionStart() ShowError("سفارش هنوز تأیید نشده است")
```

### BR-PRD-02: تغییر وضعیت سفارش با شروع مرحله اول

```
WHEN ProductionManager clicks "Start" on FirstStep THEN Order.Status = InProcess ProductionOrder.ProductionStartDate = NOW() Log: "تولید شروع شد"
```

### BR-PRD-03: ماتریس دسترسی اپراتور vs مدیر تولید
```
// اپراتور ایستگاه کاری CAN DO:

- Change step status: Start → InProcess
- Change step status: InProcess → InVerify
- Add notes/comments

CANNOT DO:

- Change step status to Done
- Change step status to Reject
- Start production (only ProductionManager)

// مدیر تولید CAN DO:

- All operator actions
- Change step status: InVerify → Done
- Change step status: InVerify → Reject
- Start production (first step)
- Issue material from warehouse
- Generate production report

```

### BR-PRD-04: تکمیل تولید و تغییر وضعیت سفارش

```
WHEN ALL ProductionSteps.Status = Done THEN ProductionOrder.Status = Done Order.Status = Done ProductionOrder.ProductionEndDate = NOW()

TRIGGER: GenerateProductionReport()
```

### BR-PRD-05: گزارش تولید و تسویه WIP

```
WHEN GenerateProductionReport THEN // کاهش موجودی WIP WIP_Warehouse.Quantity -= Report.InputQuantity

// افزایش موجودی محصول نهایی FinishedGoods_Warehouse.Quantity += Report.OutputQuantity

// افزایش موجودی ضایعات Scrap_Warehouse.Quantity += Report.WasteQuantity

// تعیین تکلیف ضایعات IF Report.WasteOwner = Customer THEN CreateInvoice(WasteQuantity × UnitPrice) AddToCustomerDebt() ELSE IF Report.WasteOwner = Company THEN AddToCompanyOverheadCost()

// بازگشت زینک/قالب ReturnZincToWarehouse() CheckZincPhysicalStatus()
```

### BR-PRD-06: Audit Log دقیق

```
EVERY STATUS CHANGE must log:

- Exact datetime (year, month, day, hour, minute, second)
- User who made the change
- From status
- To status
- Reason (if provided)

This log is IMMUTABLE (cannot be deleted or modified)
```


### BR-PRD-07: مدیریت خرابی زینک در حین تولید

```
IF Operator reports Zinc damaged during production THEN

1. ProductionStep.Status = Hold
2. Order.Status = Hold - Material Issue
3. Zinc.Status = Damaged
4. CreateTask(CustomerService, "تعیین تکلیف زینک خراب")
5. NotifyProductionManager()

Customer must decide: - Provide new zinc → Order returns to Approved - Use alternative zinc → Order returns to Approved - Cancel order → Order.Status = Cancelled
```

## عملیات اصلی (Use Cases)

### UC-PRD-01: شروع تولید
- **Actor**: مدیر تولید
- **Precondition**: سفارش `Approved` است
- **Flow**:
  1. مدیر تولید کارتابل سفارشات تأیید شده را باز می‌کند
  2. سفارش مورد نظر را انتخاب می‌کند
  3. تمام اطلاعات سفارش را بررسی می‌کند:
     - نام کار
     - سایز مقوا
     - شماره زینک
     - مراحل (چاپ، سلفون، UV، لترپرس، برش، بسته‌بندی)
  4. دستور خروج مواد از انبار را صادر می‌کند
  5. انباردار مواد را تحویل می‌دهد (ثبت در سیستم)
  6. مدیر تولید روی مرحله اول (مثلاً چاپ) دکمه `Start` را می‌زند
  7. سیستم:
     - وضعیت سفارش را به `InProcess` تغییر می‌دهد
     - وضعیت مرحله را به `Start` تغییر می‌دهد
     - به اپراتور ایستگاه چاپ اطلاع می‌دهد
  8. اپراتور چاپ کار را شروع می‌کند

### UC-PRD-02: تغییر وضعیت مرحله توسط اپراتور
- **Actor**: اپراتور ایستگاه کاری
- **Precondition**: مرحله در وضعیت `Start` یا `InProcess`
- **Flow**:
  1. اپراتور کارتابل خود را باز می‌کند
  2. سفارش مربوطه را می‌بیند
  3. وضعیت را تغییر می‌دهد:
     - `Start` → `InProcess` (شروع کار)
     - `InProcess` → `InVerify` (پایان کار، آماده بررسی)
  4. سیستم تغییر را در `ProductionStepLog` ثبت می‌کند
  5. مدیر تولید اطلاع‌رسانی می‌شود (اگر `InVerify`)

### UC-PRD-03: تأیید یا رد مرحله توسط مدیر تولید
- **Actor**: مدیر تولید
- **Precondition**: مرحله در وضعیت `InVerify`
- **Flow**:
  1. مدیر تولید خروجی مرحله را بررسی می‌کند
  2. اگر مشکل نداشت:
     - وضعیت را به `Done` تغییر می‌دهد
     - مرحله بعدی فعال می‌شود
  3. اگر مشکل داشت:
     - وضعیت را به `Reject` تغییر می‌دهد
     - دلیل رد را وارد می‌کند
     - مرحله به اپراتور برمی‌گردد برای اصلاح
  4. سیستم تغییرات را لاگ می‌کند

### UC-PRD-04: تکمیل تولید و گزارش ضایعات
- **Actor**: مدیر تولید
- **Precondition**: تمام مراحل `Done` هستند
- **Flow**:
  1. مدیر تولید فرم "گزارش تولید" را باز می‌کند
  2. اطلاعات را وارد می‌کند:
     - تعداد ورودی از WIP (خودکار از سیستم)
     - تعداد تولید سالم (دستی)
     - تعداد ضایعات (دستی)
     - علت ضایعات (از لیست کشویی)
     - ضایعات با کیست؟ (مشتری / شرکت)
     - توضیحات (اختیاری)
  3. سیستم به صورت خودکار:
     - انبار WIP را تسویه می‌کند
     - محصول نهایی را به انبار محصول نهایی منتقل می‌کند
     - ضایعات را به انبار ضایعات منتقل می‌کند
     - در صورت نیاز، فاکتور ضایعات برای مشتری صادر می‌کند
  4. وضعیت سفارش به `Done` تغییر می‌کند
  5. زینک/قالب به انبار بازگردانده می‌شود

### UC-PRD-05: بازگشت زینک از تولید
- **Actor**: مدیر تولید / انباردار
- **Precondition**: تولید تکمیل شده
- **Flow**:
  1. مدیر تولید وضعیت فیزیکی زینک را بررسی می‌کند
  2. یکی از حالت‌ها را انتخاب می‌کند:
     - **سالم/کارکرده**: وضعیت زینک → `Used` → ورود به آرشیو
     - **خراب**: وضعیت زینک → `Damaged` → ایجاد تسک امور مشتریان
  3. انباردار تحویل فیزیکی می‌گیرد
  4. سیستم تاریخچه زینک را به‌روزرسانی می‌کند

### UC-PRD-06: برنامه‌ریزی حضور ناظر مشتری
- **Actor**: مدیر تولید
- **Precondition**: سفارش `RequiresSupervisor = true`
- **Flow**:
  1. مدیر تولید زمان شروع چاپ را برنامه‌ریزی می‌کند
  2. سیستم ساعت تقریبی حضور ناظر را محاسبه می‌کند
  3. پیامک/ایمیل به مشتری ارسال می‌شود:
     "سفارش شماره X در تاریخ Y ساعت Z نیاز به حضور ناظر دارد"
  4. در `ProductionSchedule` ثبت می‌شود

## صفحات UI پیشنهادی

1. **داشبورد تولید**: نمایش سفارشات فعال با کد رنگی وضعیت
2. **کارتابل مدیر تولید**: لیست سفارشات تأیید شده + دکمه‌های اقدام
3. **کارتابل اپراتور**: لیست سفارشات اختصاص‌یافته به ایستگاه کاری
4. **فرم تغییر وضعیت مرحله**: با اعتبارسنجی
5. **فرم گزارش تولید**: با محاسبات خودکار
6. **تاریخچه تغییرات مرحله**: Audit Log کامل
7. **برنامه‌ریزی تولید**: تقویم تولید با اولویت‌بندی
8. **گزارش راندمان تولید**: درصد ضایعات، زمان تولید، ...
9. **گزارش ضایعات**: تفکیک بر اساس علت، مشتری، محصول

## ماتریس دسترسی ایستگاه‌های کاری

| عملیات | اپراتور | مدیر تولید | منشی | انباردار |
|---------|:---------:|:------------:|:------:|:----------:|
| Start مرحله | ✅ | ✅ | ❌ | ❌ |
| تغییر به InProcess | ✅ | ✅ | ❌ | ❌ |
| تغییر به InVerify | ✅ | ✅ | ❌ | ❌ |
| تأیید (Done) | ❌ | ✅ | ❌ | ❌ |
| رد (Reject) | ❌ | ✅ | ❌ | ❌ |
| صدور دستور خروج مواد | ❌ | ✅ | ❌ | ❌ |
| ثبت گزارش تولید | ❌ | ✅ | ❌ | ❌ |
| مشاهده وضعیت سفارش | ✅ | ✅ | ✅ | ✅ |

## مراحل تولید قابل تنظیم

سیستم باید از مراحل زیر پشتیبانی کند (قابل تنظیم بر اساس نوع سفارش):

1. **چاپ (Printing)**: چاپ بر روی کاغذ با زینک
2. **سلفون (Lamination)**: روکش سلفون (مات/براق)
3. **UV**: لایه محافظ UV
4. **لترپرس (Letterpress)**:
   - تیغ کامل (برش کامل)
   - نیم‌تیغ (مثل لیبل)
   - برجسته
   - تیغ و برجسته (همزمان)
5. **برش (Cutting)**: برش نهایی به سایز محصول
6. **بسته‌بندی (Packing)**: بسته‌بندی نهایی

## ارجاعات
- فلوچارت تولید: [فلوچارت فرآیند تولید](../03-Diagrams/Production-Flow.md)
- ماژول سفارشات: [IDX-ORD-Overview](../Modules/OrderManagement/IDX-ORD-Overview.md)
- ماژول انبار: [IDX-INV-Overview](../Modules/Inventory/IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../Modules/ZincLifecycle/IDX-ZNC-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../ADR-Root-Proposed-Changes.md)