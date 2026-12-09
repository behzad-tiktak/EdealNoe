---
title: ماژول تحویل و مجوز خروج
project: JCG-Core
module: Delivery
status: طراحی شده
tags: [module, delivery, gate, credit, critical]
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# 🚚 ماژول تحویل و مجوز خروج (Delivery & Gate Control)

## اهمیت ماژول
این ماژول **دروازه نهایی** خروج کالا از کارخانه است. تمام کنترل‌های مالی، اعتبارسنجی مشتری و مجوزهای قانونی در این ماژول انجام می‌شود. اشتباه در این ماژول می‌تواند منجر به خروج کالای بدون تسویه یا اختلافات مالی شود.

## موجودیت‌های اصلی (Entities)

### DeliveryOrder (سفارش تحویل)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش والد |
| DeliveryStatus | enum | Block/InProcess/Done/Denied |
| TotalAmount | decimal | مبلغ کل سفارش |
| PaidAmount | decimal | مبلغ پرداخت شده |
| RemainingAmount | decimal | مبلغ باقی‌مانده |
| PaymentStatus | enum | Unpaid/Partial/Paid |
| HasBouncedCheck | bool | آیا چک برگشتی دارد؟ |
| CreditLimit | decimal | سقف اعتبار مشتری |
| CreditUsed | decimal | اعتبار استفاده شده |
| CreditRemaining | decimal | اعتبار باقی‌مانده |
| ExitPermissionGranted | bool | مجوز خروج صادر شده؟ |
| ExitPermissionDate | datetime? | تاریخ صدور مجوز |
| GrantedByUserId | int? | کاربر صادرکننده مجوز |
| DeliveryDate | datetime? | تاریخ تحویل به مشتری |
| ReceivedByCustomer | string | نام تحویل‌گیرنده |
| NationalId | string | کد ملی تحویل‌گیرنده |
| Signature | string | امضای دیجیتال/تصویر |
| Notes | string | توضیحات |

### DeliveryLog (تاریخچه تغییرات تحویل)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| DeliveryOrderId | int | شناسه سفارش تحویل |
| FromStatus | enum | وضعیت قبلی |
| ToStatus | enum | وضعیت جدید |
| ChangedByUserId | int | کاربر تغییردهنده |
| ChangedAt | datetime | زمان تغییر |
| Reason | string | دلیل تغییر |

### CustomerCredit (اعتبار مشتری)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| CustomerId | int | شناسه مشتری |
| CreditLimit | decimal | سقف اعتبار تخصیص یافته |
| UsedCredit | decimal | اعتبار استفاده شده |
| AvailableCredit | decimal | اعتبار در دسترس |
| InventoryValue | decimal | ارزش ریالی انبار امانی (وثیقه) |
| LastUpdated | datetime | آخرین به‌روزرسانی |
| CalculationMethod | enum | Fixed/InventoryBased/Mixed |

### ExitPermission (مجوز خروج)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| PermissionNumber | string | شماره مجوز (مثل EXIT-1403-00123) |
| DeliveryOrderId | int | شناسه سفارش تحویل |
| ExitType | enum | Product/Zinc/Mold/Waste/Other |
| ItemDescription | string | شرح کالا/محصول |
| Quantity | int | تعداد/مقدار |
| IssuedAt | datetime | تاریخ صدور |
| IssuedByUserId | int | صادرکننده |
| ValidUntil | datetime | اعتبار مجوز (مثلاً ۲۴ ساعت) |
| IsUsed | bool | آیا استفاده شده؟ |
| UsedAt | datetime? | زمان استفاده |
| GateKeeperId | int? | نگهبان تأییدکننده |

### ExitGateLog (گزارش نگهبانی)

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| ExitPermissionId | int | شناسه مجوز |
| GateKeeperId | int | نگهبان |
| ExitDateTime | datetime | زمان خروج |
| VehiclePlate | string | شماره پلاک وسیله نقلیه |
| DriverName | string | نام راننده |
| DriverNationalId | string | کد ملی راننده |
| Notes | string | توضیحات |

## قوانین تجاری (Business Rules)

### BR-DLV-01: وضعیت Deliver فقط برای سفارشات Done
```
IF Order.Status != Done THEN BlockDeliveryProcess() ShowError("سفارش هنوز تکمیل نشده است")
```

### BR-DLV-02: زیرحالت‌های Deliver
```
Deliver Status can be:

- Block: عدم تسویه حساب → خروج ممنوع
- InProcess: در حال تسویه → خروج ممنوع (اما در حال بررسی)
- Done: تسویه کامل → مجاز به خروج
- Denied: رد شده (مثلاً چک برگشتی) → خروج ممنوع
```

### BR-DLV-03: دسترسی فقط مدیران ارشد/مالی
```
IF User.Role NOT IN (FinanceManager, SeniorManager, CEO) THEN BlockDeliveryStatusChange() ShowError("فقط مدیران ارشد/مالی مجاز به تغییر وضعیت تحویل هستند")

// منشی هیچ دسترسی به این بخش ندارد IF User.Role = Secretary THEN BlockAllDeliveryActions()
```

### BR-DLV-04: بررسی تسویه حساب
```
WHEN CheckPaymentStatus THEN TotalAmount = Order.FinalPrice PaidAmount = Sum(AllPayments) RemainingAmount = TotalAmount - PaidAmount

IF RemainingAmount = 0 THEN DeliveryStatus = Done ExitPermission = Granted ELSE IF RemainingAmount > 0 AND PaymentInProgress THEN DeliveryStatus = InProcess ExitPermission = Blocked ELSE THEN DeliveryStatus = Block ExitPermission = Blocked
```

### BR-DLV-05: بررسی چک برگشتی
```
IF Customer.HasBouncedCheck = true THEN DeliveryStatus = Denied ExitPermission = Blocked ShowWarning("مشتری دارای چک برگشتی است")

REQUIRE SeniorManagerApproval to override
```

### BR-DLV-06: اعتبارسنجی بر اساس انبار امانی (فاز ۲)
```
// محاسبه ارزش ریالی انبار امانی مشتری InventoryValue = SUM(InventoryItem.Quantity × UnitPrice) WHERE Warehouse.OwnerCustomerId = CustomerId

// تعیین سقف اعتبار IF CalculationMethod = InventoryBased THEN CreditLimit = InventoryValue × Coefficient (مثلاً 0.7)

// بررسی اعتبار قبل از ثبت سفارش جدید IF NewOrder.Amount > AvailableCredit THEN ShowWarning("سفارش از سقف اعتبار مشتری بیشتر است") REQUIRE FinanceManagerApproval
```

### BR-DLV-07: صدور مجوز خروج
```
WHEN GrantExitPermission THEN REQUIRE: - DeliveryStatus = Done - All payments verified - No bounced checks

GENERATE: - PermissionNumber (unique) - ValidUntil (مثلاً 24 hours from now) - QR Code / Barcode (for gate scanning)

NOTIFY: - GateKeeper (نگهبانی) - Customer (پیامک: "مجوز خروج صادر شد")
```

### BR-DLV-08: بررسی مجوز در نگهبانی

```
WHEN GateKeeper scans ExitPermission THEN CHECK: - Permission exists? - Is valid (not expired)? - Is used? (prevent double exit) - Items match permission?

IF ALL OK THEN RecordExit() MarkPermissionAsUsed() AllowExit() ELSE THEN BlockExit() AlertSecurity()
```

### BR-DLV-09: خروج زینک/قالب امانی
```
IF ExitType IN (Zinc, Mold) THEN REQUIRE: - Customer is the owner - Zinc/Mold status allows exit (not InProduction) - Written request from customer - Manager approval

UPON EXIT: - Remove from inventory - Record in ZincMovementLog - Get customer signature
```

### BR-DLV-10: خروج ضایعات
```
IF ExitType = Waste THEN REQUIRE: - Waste is recorded in Scrap warehouse - Manager approval - Weight verification (if applicable)

UPON EXIT: - Decrease Scrap warehouse - Record exit log - If sold: record revenue
```


## عملیات اصلی (Use Cases)

### UC-DLV-01: بررسی وضعیت تحویل
- **Actor**: مدیر مالی
- **Precondition**: سفارش `Done` است
- **Flow**:
  1. مدیر مالی لیست سفارشات `Done` را باز می‌کند
  2. سفارش مورد نظر را انتخاب می‌کند
  3. سیستم اطلاعات مالی را نمایش می‌دهد:
     - مبلغ کل
     - مبلغ پرداخت شده
     - مبلغ باقی‌مانده
     - وضعیت چک‌ها
     - سقف اعتبار مشتری
  4. مدیر مالی تصمیم می‌گیرد:
     - تسویه کامل → `Deliver = Done`
     - در حال تسویه → `Deliver = InProcess`
     - عدم تسویه → `Deliver = Block`
     - چک برگشتی → `Deliver = Denied`

### UC-DLV-02: صدور مجوز خروج
- **Actor**: مدیر مالی / مدیر ارشد
- **Precondition**: `Deliver = Done`
- **Flow**:
  1. مدیر مالی دکمه "صدور مجوز خروج" را می‌زند
  2. سیستم اطلاعات خروج را تأیید می‌کند:
     - نوع کالا (محصول نهایی / زینک / قالب / ضایعات)
     - تعداد/مقدار
     - مشخصات تحویل‌گیرنده
  3. سیستم مجوز خروج را تولید می‌کند:
     - شماره مجوز
     - QR Code / Barcode
     - اعتبار ۲۴ ساعته
  4. مجوز به نگهبانی ارسال می‌شود
  5. پیامک به مشتری: "مجوز خروج سفارش X صادر شد"

### UC-DLV-03: خروج کالا در نگهبانی
- **Actor**: نگهبان
- **Precondition**: مجوز خروج صادر شده
- **Flow**:
  1. مشتری/راننده به درب خروجی می‌رسد
  2. مجوز خروج (کاغذی یا دیجیتال) را ارائه می‌دهد
  3. نگهبان QR Code را اسکن می‌کند
  4. سیستم مجوز را بررسی می‌کند:
     - معتبر است؟
     - منقضی نشده؟
     - قبلاً استفاده نشده؟
  5. نگهبان اطلاعات وسیله نقلیه را وارد می‌کند:
     - شماره پلاک
     - نام راننده
     - کد ملی راننده
  6. نگهبان تأیید می‌کند
  7. سیستم:
     - مجوز را به عنوان "استفاده شده" علامت‌گذاری می‌کند
     - گزارش خروج را ثبت می‌کند
     - کالا از انبار خارج می‌شود
  8. درب باز می‌شود

### UC-DLV-04: خروج زینک امانی به درخواست مشتری
- **Actor**: انباردار + مدیر
- **Precondition**: مشتری درخواست کتبی داده
- **Flow**:
  1. مشتری درخواست کتبی تحویل زینک را ارائه می‌دهد
  2. مدیر تأیید می‌کند
  3. انباردار زینک را پیدا می‌کند:
     - بررسی وضعیت (باید `Archived` یا `Used` باشد)
     - بررسی محل (باید در انبار باشد، نه در تولید)
  4. مجوز خروج زینک صادر می‌شود
  5. مشتری مراجعه می‌کند
  6. انباردار زینک را تحویل می‌دهد
  7. امضای مشتری دریافت می‌شود
  8. در سیستم:
     - زینک از انبار خارج می‌شود
     - در `ZincMovementLog` ثبت می‌شود
     - وضعیت: `Delivered to Customer`

### UC-DLV-05: محاسبه اعتبار مشتری (فاز ۲)
- **Actor**: سیستم (خودکار) / مدیر مالی (دستی)
- **Flow**:
  1. سیستم ارزش ریالی انبار امانی مشتری را محاسبه می‌کند:
     -遍历 تمام کالاهای موجود به نام مشتری
     - ضرب در قیمت واحد (قیمت روز یا قیمت تمام‌شده)
     - جمع کل = `InventoryValue`
  2. سقف اعتبار محاسبه می‌شود:
     - `CreditLimit = InventoryValue × Coefficient`
     - مثلاً ضریب 0.7 = 70٪ ارزش انبار
  3. اعتبار در دسترس:
     - `AvailableCredit = CreditLimit - UsedCredit`
  4. هنگام ثبت سفارش جدید:
     - اگر مبلغ سفارش > `AvailableCredit` → هشدار
     - نیاز به تأیید مدیر مالی

## صفحات UI پیشنهادی

1. **داشبورد تحویل**: نمایش سفارشات `Done` با وضعیت تحویل
2. **لیست سفارشات در انتظار تحویل**: با فیلتر بر اساس وضعیت
3. **فرم بررسی مالی**: نمایش جزئیات پرداخت و تسویه
4. **فرم صدور مجوز خروج**: با تولید QR Code
5. **ترمینال نگهبانی**: رابط ساده برای اسکن مجوز و ثبت خروج
6. **گزارش مجوزهای خروج**: روزانه/ماهانه
7. **گزارش اعتبار مشتریان**: سقف اعتبار، استفاده شده، باقی‌مانده
8. **گزارش خروج زینک/قالب**: تاریخچه تحویل به مشتری
9. **گزارش خروج ضایعات**: مقدار و ارزش ضایعات خارج شده

## انواع خروج

### ۱. خروج محصول نهایی
- نیاز به مجوز خروج
- بررسی تسویه حساب
- تحویل به مشتری

### ۲. خروج زینک/قالب امانی
- درخواست کتبی مشتری
- تأیید مدیر
- بررسی وضعیت زینک
- امضای تحویل

### ۳. خروج ضایعات
- تأیید مدیر تولید
- وزن‌کشی (در صورت نیاز)
- ثبت خروج

### ۴. خروج مواد اولیه (برگشت به مشتری)
- نادر است
- نیاز به تأیید مدیر ارشد
- ثبت دقیق

## یکپارچگی با سایر ماژول‌ها

```mermaid
flowchart LR
    ORD[ماژول سفارشات] -->|سفارش Done| DLV[ماژول تحویل]
    INV[ماژول انبار] -->|ارزش انبار امانی| DLV
    FIN[ماژول مالی<br/>فاز آینده] -->|وضعیت پرداخت| DLV
    DLV -->|مجوز خروج| GATE[نگهبانی]
    DLV -->|خروج کالا| INV
    DLV -->|خروج زینک| ZNC[ماژول زینک]
```

## ارجاعات

- ماژول سفارشات: [IDX-ORD-Overview](../Modules/OrderManagement/IDX-ORD-Overview.md)
- ماژول انبار: [IDX-INV-Overview](../Modules/Inventory/IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../Modules/ZincLifecycle/IDX-ZNC-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../ADR-Root-Proposed-Changes.md)
- سوالات باز: [KB-Root-Open-Questions#دسته-۳-فروش-مقوا-و-مالی](../KB-Root-Open-Questions.md#دسته-۳-فروش-مقوا-و-مالی)