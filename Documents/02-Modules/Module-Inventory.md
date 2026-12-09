---
title: ماژول انبارداری چندمکانی
project: JCG-Core
module: Inventory
status: طراحی شده
tags: [module, inventory, warehouse, critical]
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# 📦 ماژول انبارداری چندمکانی (Multi-Location Inventory)

## اهمیت ماژول
این ماژول **قلب تپنده** سیستم است. تمام مواد اولیه، محصولات نیمه‌ساخته، محصول نهایی و دارایی‌های امانی مشتری در این ماژول مدیریت می‌شوند. دقت و یکپارچگی این ماژول، مستقیماً بر اعتماد مشتری و کارایی تولید تأثیر می‌گذارد.

## معماری انبارهای مجازی

سیستم از **چهار نوع انبار مجازی** استفاده می‌کند:

```mermaid
flowchart TB
    subgraph INV [سیستم انبارداری JCG-Core]
        CI[انبار عمومی شرکت<br/>Company Inventory]
        CC[انبار امانی مشتریان<br/>Customer Consignment]
        WIP[انبار مجازی خط تولید<br/>Work in Progress]
        SC[انبار ضایعات<br/>Scrap]
        FIN[انبار محصول نهایی<br/>Finished Goods]
    end
    
    CI -->|فروش به مشتری| CC
    CC -->|حواله برای تولید| WIP
    WIP -->|تولید سالم| FIN
    WIP -->|ضایعات| SC
    
    style CC fill:#74c0fc,stroke:#1971c2
    style WIP fill:#ffd43b,stroke:#f08c00
    style SC fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style FIN fill:#51cf66,stroke:#2f9e44,color:#fff
```
## موجودیت‌های اصلی (Entities)

### Warehouse (انبار)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|Code|string|کد انبار (COMP, CUST-A, WIP, SCRAP, FIN)|
|Name|string|نام انبار|
|Type|enum|Company/Customer/WIP/Scrap/Finished|
|OwnerCustomerId|int?|شناسه مشتری صاحب (فقط برای انبار امانی)|
|IsActive|bool|فعال/غیرفعال|

### InventoryItem (موجودی انبار)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|WarehouseId|int|شناسه انبار|
|MaterialId|int|شناسه کالا|
|Quantity|decimal|مقدار موجود|
|Unit|enum|Bundle/Sheet/Kilogram/Piece/Barrel|
|BatchNumber|string|شماره بچ (برای ردیابی)|
|EntryDate|datetime|تاریخ ورود|
|ExpiryDate|datetime?|تاریخ انقضا (در صورت وجود)|
|Status|enum|Available/Reserved/InTransit|

### Material (کالا/ماده اولیه)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|Code|string|کد کالا|
|Name|string|نام کالا|
|Category|enum|Paper/Ink/Lamination/Chemical/Mold/Zinc/Other|
|IsConsumable|bool|مصرفی (مقوا، مرکب) یا بازگشتی (زینک، قالب)|
|DefaultUnit|enum|واحد پیش‌فرض|
|RequiresApproval|bool|نیاز به تأییدیه برای ورود/خروج|

### PaperType (نوع کاغذ)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|Name|string|نام (پشت توسی، گلاسه، ...)|
|Description|string|توضیحات|

### PaperBrand (برند کاغذ)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|Name|string|نام برند|
|Country|string|کشور مبدا|

### PaperSupplier (فروشنده کاغذ)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|Name|string|نام فروشنده|
|ContactInfo|string|اطلاعات تماس|

### InventoryTransaction (تراکنش انبار)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|TransactionNumber|string|شماره سند (انبار)|
|TransactionType|enum|Receipt/Issue/Transfer/Adjustment|
|TransactionSubType|enum|FromCustomer/FromProduction/ForProduction/ToCustomer/Scrap|
|WarehouseId|int|انبار مبدا/مقصد|
|MaterialId|int|شناسه کالا|
|Quantity|decimal|مقدار|
|Unit|enum|واحد|
|RelatedOrderId|int?|سفارش مرتبط|
|RelatedZincId|int?|زینک مرتبط|
|TransactionDate|datetime|تاریخ تراکنش|
|CreatedByUserId|int|کاربر ثبت‌کننده|
|ApprovedByUserId|int?|کاربر تأییدکننده|
|Notes|string|توضیحات|
|DriverNumber|string|شماره راننده (برای ورود از مشتری)|

### InventoryDailyLog (گزارش روزانه انبار)

|فیلد|نوع|توضیح|
|---|---|---|
|Id|int|کلید اصلی|
|Date|date|تاریخ|
|TotalReceipts|int|تعداد کل ورودی‌ها|
|TotalIssues|int|تعداد کل خروجی‌ها|
|ReceiptDetails|json|جزئیات ورودی‌ها|
|IssueDetails|json|جزئیات خروجی‌ها|
|CreatedAt|datetime|تاریخ ایجاد|

## نمودار فرآیند
ارجاع: [فلوچارت فرآیند انبار](../03-Diagrams/Inventory-Flow.md)

## قوانین تجاری (Business Rules)

### BR-INV-01: فیلدهای اجباری ورود به انبار
```
WHEN InsertInventoryReceipt
  REQUIRE:
    - OwnerCustomerId (صاحب کالا)
    - MaterialType (نوع کالا)
    - PaperBrand (برند کاغذ - اگر کاغذ است)
    - Supplier (فروشنده)
    - Dimensions (ابعاد - طول × عرض)
    - Grammage (گرماژ - اگر کاغذ است)
    - Quantity (مقدار)
    - Unit (واحد: بند/ورق/کیلوگرم)
    - DriverNumber (شماره راننده)
    - TransactionDate (تاریخ)
  
  IF ANY FIELD IS NULL
    THEN ShowError("تمام فیلدها اجباری هستند")
```

### BR-INV-02: دستور خروج فقط توسط مدیر تولید

```
IF TransactionType = Issue AND TransactionSubType = ForProduction
THEN
  REQUIRE ApprovedByUserId = ProductionManagerId
  IF NOT ProductionManager
    THEN ShowError("فقط مدیر تولید مجاز به صدور دستور خروج برای تولید است")
```
### BR-INV-03: جلوگیری از حذف arbitrary

```
IF User tries to DELETE InventoryTransaction
THEN
  BlockDeletion()
  ShowError("حذف سند انبار مجاز نیست. برای اصلاح، سند معکوس ثبت کنید")
  
  SuggestAction:
    1. ثبت سند اصلاحی (Adjustment)
    2. یا ثبت سند معکوس + سند جدید
```
### BR-INV-04: جستجو بر اساس مشتری
```
WHEN SearchInventory BY CustomerId
THEN
  RETURN all InventoryItems WHERE:
    - Warehouse.OwnerCustomerId = CustomerId
    - Warehouse.Type = Customer
    - InventoryItem.Status = Available
  
  EXCLUDE items WHERE:
    - Warehouse.Type = WIP (مواد در حال مصرف در خط تولید)
  
  INCLUDE items WHERE:
    - Material.IsConsumable = false (زینک، قالب - حتی اگر در تولید هستند)
```
### BR-INV-05: تفکیک انبار مصرفی و بازگشتی

```
IF Material.IsConsumable = true (مقوا، مرکب، سلفون، الکل، دارو)
THEN
  Upon Issue to Production:
    - Decrease Customer Warehouse
    - Increase WIP Warehouse
  Upon Production Report:
    - Decrease WIP (consumed)
    - Increase Finished Goods (produced)
    - Increase Scrap (waste)

IF Material.IsConsumable = false (زینک، قالب)
THEN
  Upon Issue to Production:
    - Change Status to "In Production"
    - Do NOT decrease quantity (just track location)
  Upon Return from Production:
    - Change Status to "Used" or "Damaged"
    - Return to Archive
```
### BR-INV-06: ثبت لاگ روزانه
```code
AT END OF EACH DAY (or manually triggered)
THEN
  Generate InventoryDailyLog:
    - Count all Receipts today
    - Count all Issues today
    - Categorize by material type
    - Store in dashboard for display
```
## عملیات اصلی (Use Cases)

### UC-INV-01: ثبت ورود به انبار از مشتری

- **Actor**: انباردار
- **Precondition**: مشتری در سیستم تعریف شده
- **Flow**:
    1. انباردار فرم "ورود به انبار" را باز می‌کند
    2. نوع ورود: "از مشتری"
    3. اطلاعات اجباری را وارد می‌کند:
        - صاحب کالا (مشتری)
        - نوع کاغذ (پشت توسی، گلاسه، ...)
        - برند کاغذ
        - فروشنده
        - ابعاد (طول × عرض)
        - گرماژ
        - مقدار (با واحد: بند/ورق/کیلوگرم)
        - شماره راننده
        - توضیحات (اختیاری)
    4. تاریخ ثبت به صورت خودکار درج می‌شود
    5. سیستم موجودی انبار امانی مشتری را به‌روزرسانی می‌کند
    6. سند در داشبورد روزانه نمایش داده می‌شود
    7. منشی نیز می‌تواند ورودی را تأیید کند (Double Check)

### UC-INV-02: ثبت ورود به انبار از خط تولید

- **Actor**: انباردار / مدیر تولید
- **Precondition**: تولید تکمیل شده
- **Flow**:
    1. فرم "ورود از تولید" باز می‌شود
    2. سفارش مرتبط انتخاب می‌شود
    3. گزارش تولید وارد می‌شود:
        - تعداد محصول سالم
        - تعداد ضایعات
    4. سیستم به صورت خودکار:
        - محصول سالم را به انبار محصول نهایی منتقل می‌کند
        - ضایعات را به انبار ضایعات منتقل می‌کند
        - انبار WIP را تسویه می‌کند
    5. زینک/قالب نیز بررسی و به انبار بازگردانده می‌شود

### UC-INV-03: صدور دستور خروج برای تولید

- **Actor**: مدیر تولید
- **Precondition**: سفارش `Approved` است
- **Flow**:
    1. مدیر تولید سفارش را باز می‌کند
    2. دکمه "صدور دستور خروج مواد" را می‌زند
    3. سیستم لیست مواد مورد نیاز را نمایش می‌دهد
    4. مدیر تولید تأیید می‌کند
    5. انباردار دستور را مشاهده می‌کند
    6. انباردار مواد را تحویل فیزیکی می‌دهد
    7. در سیستم ثبت می‌کند:
        - کاهش موجودی انبار مشتری
        - افزایش موجودی انبار WIP
    8. زینک نیز با دستور مدیر تولید خارج می‌شود

### UC-INV-04: صدور مجوز خروج برای مشتری

- **Actor**: مدیران ارشد / مالی
- **Precondition**: سفارش `Done` است
- **Flow**:
    1. مدیر مالی وضعیت تسویه حساب را بررسی می‌کند
    2. اگر تسویه کامل → وضعیت `Deliver = Done`
    3. مجوز خروج صادر می‌شود
    4. نگهبانی مجوز را مشاهده می‌کند
    5. کالا/محصول تحویل مشتری داده می‌شود

### UC-INV-05: جستجوی موجودی مشتری

- **Actor**: منشی / انباردار / مدیر تولید
- **Flow**:
    1. کاربر نام یا کد مشتری را وارد می‌کند
    2. سیستم تمام کالاهای موجود به نام آن مشتری را نمایش می‌دهد
    3. شامل:
        - مقوای موجود در انبار امانی
        - زینک/قالب در آرشیو (حتی اگر در تولید هستند)
    4. شامل نمی‌شود:
        - مقوایی که در حال مصرف در خط تولید است (WIP)
    5. کاربر می‌تواند جزئیات هر کالا را ببیند

### UC-INV-06: ثبت سند اصلاحی

- **Actor**: انباردار
- **Precondition**: اشتباه در ثبت قبلی
- **Flow**:
    1. انباردار سند اشتباه را پیدا می‌کند
    2. دکمه "ثبت سند اصلاحی" را می‌زند
    3. نوع اصلاح:
        - افزایش موجودی
        - کاهش موجودی
        - تغییر مشخصات
    4. دلیل اصلاح را وارد می‌کند
    5. سیستم سند اصلاحی را ثبت می‌کند
    6. موجودی نهایی به‌روز می‌شود
    7. تمام سوابق در Audit Log حفظ می‌شوند

## صفحات UI پیشنهادی

1. **داشبورد انبار**: نمایش ورودی/خروجی روزانه با نمودار
2. **لیست موجودی**: با فیلتر بر اساس انبار، مشتری، نوع کالا
3. **فرم ورود به انبار**: فرم با فیلدهای اجباری
4. **فرم خروج از انبار**: با انتخاب نوع خروج (تولید/مشتری)
5. **جستجوی موجودی مشتری**: ورود کد/نام مشتری → نمایش تمام کالاها
6. **گزارش روزانه انبار**: ورودی/خروجی‌های امروز
7. **گزارش مغایرت**: مقایسه موجودی سیستم با انبارگردانی
8. **مدیریت تعریف کالاها**:
    - صفحه مدیریت نوع کاغذ
    - صفحه مدیریت برند کاغذ
    - صفحه مدیریت فروشنده کاغذ
    - تعریف قالب (سایز، نام، صاحب، تعداد لایه)
    - تعریف زینک (با پارامترهای اختصاصی)

## پارامترهای اختصاصی کالاها

### کاغذ/مقوا

- نوع (پشت توسی، گلاسه، ...)
- برند
- فروشنده
- ابعاد (طول × عرض)
- گرماژ
- مقدار (بند/ورق/کیلوگرم)

### سلفون

- طول (مثلاً 6500 متر)
- عرض (مثلاً 59.5)
- وزن
- نیاز به تأییدیه: ندارد

### الکل

- واحد: بشکه
- نیاز به تأییدیه: دارد

### دارو

- نیاز به تأییدیه: دارد

### زینک

- ابعاد (دو ورقی 50×70 / چهار ورقی 100×70)
- تعداد رنگ (۱ تا ۵)
- کد یکتا
- وضعیت (New/Archived/InProduction/Used/Damaged/Scrap)

### قالب

- سایز
- نام
- صاحب
- تعداد لایه (سه لایه، پنج لایه)
- کد یکتا

## ارجاعات

- فلوچارت انبار: [فلوچارت فرآیند انبار](../03-Diagrams/Inventory-Flow.md)
- ماژول سفارشات: [IDX-ORD-Overview](../Modules/OrderManagement/IDX-ORD-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../Modules/ZincLifecycle/IDX-ZNC-Overview.md)
- ماژول تولید: [IDX-PRD-Overview](../Modules/Production/IDX-PRD-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../ADR-Root-Proposed-Changes.md)