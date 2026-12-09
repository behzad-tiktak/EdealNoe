---
doc_type: business_logic
status: final
summary: قوانین تجاری ماژول خط تولید (MES)
tags: [business, rules, production]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# قوانین تجاری خط تولید (MES)

## قوانین کلیدی

### BR-PRD-01: شروع تولید فقط با سفارش تأیید شده

```csharp
IF Order.Status != 'Approved' THEN BlockProductionStart()
ShowError("سفارش هنوز تأیید نشده است")
```

### BR-PRD-02: تغییر وضعیت سفارش با شروع مرحله اول

```csharp
WHEN ProductionManager clicks "Start" on FirstStep
THEN Order.Status = 'InProcess'
     ProductionOrder.ProductionStartDate = NOW()
     Log: "تولید شروع شد"
```

### BR-PRD-03: ماتریس دسترسی اپراتور vs مدیر تولید

اپراتور ایستگاه کاری CAN DO:
- Change step status: Start → InProcess
- Change step status: InProcess → InVerify
- Add notes/comments

اپراتور CANNOT DO:
- Change step status to Done
- Change step status to Reject
- Start production (only ProductionManager)

مدیر تولید CAN DO:
- All operator actions
- Change step status: InVerify → Done
- Change step status: InVerify → Reject
- Start production (first step)
- Issue material from warehouse
- Generate production report

### BR-PRD-04: تکمیل تولید و تغییر وضعیت سفارش

```csharp
WHEN ALL ProductionSteps.Status = 'Done'
THEN ProductionOrder.Status = 'Done'
     Order.Status = 'Done'
     ProductionOrder.ProductionEndDate = NOW()
     TRIGGER: GenerateProductionReport()
```

### BR-PRD-05: گزارش تولید و تسویه WIP

```csharp
WHEN GenerateProductionReport
THEN
  // کاهش موجودی WIP
  WIP_Warehouse.Quantity -= Report.InputQuantity

  // افزایش موجودی محصول نهایی
  FinishedGoods_Warehouse.Quantity += Report.OutputQuantity

  // افزایش موجودی ضایعات
  Scrap_Warehouse.Quantity += Report.WasteQuantity

  // تعیین تکلیف ضایعات
  IF Report.WasteOwner = 'Customer'
  THEN CreateInvoice(WasteQuantity × UnitPrice)
       AddToCustomerDebt()
  ELSE IF Report.WasteOwner = 'Company'
  THEN AddToCompanyOverheadCost()

  // بازگشت زینک/قالب
  ReturnZincToWarehouse()
  CheckZincPhysicalStatus()
```

### BR-PRD-07: مدیریت خرابی زینک در حین تولید

```csharp
IF Operator reports Zinc damaged during production
THEN
  1. ProductionStep.Status = 'Hold'
  2. Order.Status = 'Hold'
  3. Zinc.Status = 'Damaged'
  4. CreateTask(CustomerService, "تعیین تکلیف زینک خراب")
  5. NotifyProductionManager()

  Customer must decide:
  - Provide new zinc → Order returns to Approved
  - Use alternative zinc → Order returns to Approved
  - Cancel order → Order.Status = 'Cancelled'
```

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

## ارجاعات

- [سفارش تولید](PRD-DOM-001-ProductionOrder.md)
- [فلوچارت تولید](PRD-DIA-001-Production-Flow.md)
- [راهنمای ماژول تولید](../IDX-PRD-Overview.md)
- [ماژول زینک](../../ZincLifecycle/IDX-ZNC-Overview.md)