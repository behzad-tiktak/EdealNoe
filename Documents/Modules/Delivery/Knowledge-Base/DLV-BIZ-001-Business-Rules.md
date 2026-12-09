---
doc_type: business_logic
status: final
summary: قوانین تجاری ماژول تحویل و مجوز خروج
tags: [business, rules, delivery]
domain: delivery
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# قوانین تجاری تحویل و مجوز خروج

## قوانین کلیدی

### BR-DLV-01: وضعیت Deliver فقط برای سفارشات Done

```csharp
IF Order.Status != 'Done' THEN BlockDeliveryProcess()
ShowError("سفارش هنوز تکمیل نشده است")
```

### BR-DLV-02: زیرحالت‌های Deliver

```csharp
Deliver Status can be:
- Block: عدم تسویه حساب → خروج ممنوع
- InProcess: در حال تسویه → خروج ممنوع (اما در حال بررسی)
- Done: تسویه کامل → مجاز به خروج
- Denied: رد شده (مثلاً چک برگشتی) → خروج ممنوع
```

### BR-DLV-03: دسترسی فقط مدیران ارشد/مالی

```csharp
IF User.Role NOT IN ('FinanceManager', 'SeniorManager', 'CEO')
THEN BlockDeliveryStatusChange()
     ShowError("فقط مدیران ارشد/مالی مجاز به تغییر وضعیت تحویل هستند")

// منشی هیچ دسترسی به این بخش ندارد
IF User.Role = 'Secretary' THEN BlockAllDeliveryActions()
```

### BR-DLV-04: بررسی تسویه حساب

```csharp
WHEN CheckPaymentStatus
THEN
  TotalAmount = Order.FinalPrice
  PaidAmount = Sum(AllPayments)
  RemainingAmount = TotalAmount - PaidAmount

  IF RemainingAmount = 0
  THEN DeliveryStatus = 'Done'
       ExitPermission = 'Granted'
  ELSE IF RemainingAmount > 0 AND PaymentInProgress
  THEN DeliveryStatus = 'InProcess'
       ExitPermission = 'Blocked'
  ELSE
  THEN DeliveryStatus = 'Block'
       ExitPermission = 'Blocked'
```

### BR-DLV-07: صدور مجوز خروج

```csharp
WHEN GrantExitPermission
THEN REQUIRE:
  - DeliveryStatus = 'Done'
  - All payments verified
  - No bounced checks

GENERATE:
  - PermissionNumber (unique)
  - ValidUntil (مثلاً 24 hours from now)
  - QR Code / Barcode (for gate scanning)

NOTIFY:
  - GateKeeper (نگهبانی)
  - Customer (پیامک: "مجوز خروج صادر شد")
```

### BR-DLV-08: بررسی مجوز در نگهبانی

```csharp
WHEN GateKeeper scans ExitPermission
THEN CHECK:
  - Permission exists?
  - Is valid (not expired)?
  - Is used? (prevent double exit)
  - Items match permission?

IF ALL OK
THEN RecordExit()
     MarkPermissionAsUsed()
     AllowExit()
ELSE
THEN BlockExit()
     AlertSecurity()
```

### BR-DLV-09: خروج زینک/قالب امانی

```csharp
IF ExitType IN ('Zinc', 'Mold')
THEN REQUIRE:
  - Customer is the owner
  - Zinc/Mold status allows exit (not InProduction)
  - Written request from customer
  - Manager approval

UPON EXIT:
  - Remove from inventory
  - Record in ZincMovementLog
  - Get customer signature
```

## ارجاعات

- [سفارش تحویل](DLV-DOM-001-DeliveryOrder.md)
- [مجوز خروج](DLV-DOM-002-ExitPermission.md)
- [راهنمای ماژول تحویل](../IDX-DLV-Overview.md)
- [ماژول زینک](../../ZincLifecycle/IDX-ZNC-Overview.md)