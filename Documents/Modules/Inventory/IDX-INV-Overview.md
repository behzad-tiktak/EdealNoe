---
doc_type: guide
status: draft
summary: راهنمای ماژول انبارداری چندمکانی (INV) — تعریف موجودیت‌ها، قوانین تجاری، وхес 달betrieb انبارها
tags:
  - module
  - inventory
  - warehouse
  - multi-location
domain: inventory
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents:
  - "[راهنمای ماژول‌ها](../../IDX-Modules-Overview.md)"
  - "[موجودیت انبار](Knowledge-Base/INV-DOM-001-Warehouse.md)"
  - "[موجودی انبار](Knowledge-Base/INV-DOM-002-InventoryItem.md)"
  - "[تراکنش انبار](Knowledge-Base/INV-DOM-003-InventoryTransaction.md)"
  - "[قوانین تجاری انبار](Knowledge-Base/INV-BIZ-001-Business-Rules.md)"
aliases:
  - ماژول انبارداری چندمکانی
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# ماژول انبارداری چندمکانی (Multi-Location Inventory)

**توکن:** `INV`
**نقش:** ماژول کسب‌وکار (Vertical Module) — مدیریت موجودی مواد اولیه، محصولات نیمه‌ساخته، محصول نهایی، و دارایی‌های امانی مشتری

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

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Code | string | NO | کد انبار (COMP, CUST-A, WIP, SCRAP, FIN) |
| Name | string | NO | نام انبار |
| Type | varchar(20) | NO | نوع: Company/Customer/WIP/Scrap/Finished |
| OwnerCustomerId | int | YES | شناسه مشتری صاحب (فقط برای انبار امانی) |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |
| UpdatedAt | datetime | YES | آخرین به‌روزرسانی |

### InventoryItem (موجودی انبار)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| WarehouseId | int | NO | شناسه انبار |
| MaterialId | int | NO | شناسه کالا |
| Quantity | decimal | NO | مقدار موجود |
| Unit | varchar(20) | NO | واحد: Bundle/Sheet/Kilogram/Piece/Barrel |
| BatchNumber | string | YES | شماره بچ (برای ردیابی) |
| EntryDate | datetime | NO | تاریخ ورود |
| ExpiryDate | datetime | YES | تاریخ انقضا (در صورت وجود) |
| CreatedAt | datetime | NO | تاریخ ثبت |
| UpdatedAt | datetime | YES | آخرین تغییر |

### InventoryTransaction (تراکنش انبار)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی (IDENTITY) |
| InventoryItemId | int | NO | شناسه موجودی (FK) |
| TransactionType | varchar(20) | NO | نوع: In/Out/Transfer/Adjustment |
| Quantity | decimal | NO | مقدار تراکنش |
| FromWarehouseId | int | YES | انباری که از آن خارج شد |
| ToWarehouseId | int | YES | انباری که به آن وارد شد |
| RelatedOrderId | int | YES | سفارش مرتبط |
| ReferenceNumber | string | YES | شماره مرجع (فاکتور، حواله) |
| ChangedByUserId | int | NO | کاربر تغییردهنده |
| ChangedAt | datetime | NO | زمان تغییر |
| Notes | string | YES | توضیحات |

## عملیات اصلی (Use Cases)

### UC-INV-01: ورود کالا به انبار

- **Actor**: انباردار
- **Flow**:
  1. انباردار نوع کالا را انتخاب می‌کند (مقوا / مواد مصرفی / زینک / قالب)
  2. در صورت مقوا یا مواد مصرفی، صاحب کالا را انتخاب می‌کند (شرکت / مشتری)
  3. در صورت زینک یا قالب، به فرآیند اختصاصی زینک ارجاع می‌شود
  4. اطلاعات اجباری ثبت می‌شود: صاحب، نوع، برند، فروشنده، ابعاد، گرماژ، مقدار، راننده
  5. تاریخ و ساعت ورود ثبت می‌شود
  6. ری رسید انبار صادر می‌شود
  7. موجودی انبار به‌روزرسانی می‌شود

### UC-INV-02: خروج کالا از انبار

- **Actor**: انباردار
- **Flow**:
  1. انباردار نوع خروج را انتخاب می‌کند (فروش / حواله تولید / ضایعات / تحویل به مشتری)
  2. کالا و مقدار را انتخاب می‌کند
  3. سیستم موجودی کافی را بررسی می‌کند
  4. حواله خروج صادر می‌شود
  5. موجودی انبار کاهش می‌یابد
  6. کالا تحویل فیزیکی می‌گیرد

### UC-INV-03: حواله WIP (خط تولید)

- **Actor**: انباردار + مدیر تولید
- **Flow**:
  1. مدیر تولید دستور خروج مواد برای تولید صادر می‌کند
  2. انباردار حواله خروج را تأیید می‌کند
  3. موجودی انبار امانی مشتری کاهش می‌یابد
  4. موجودی WIP افزایش می‌یابد
  5. مواد به خط تولید تحویل داده می‌شود

### UC-INV-04: بازگشت از WIP

- **Actor**: مدیر تولید
- **Flow**:
  1. 생산 تمام شده
  2. مواد سالم به انبار محصول نهایی منتقل می‌شود
  3. ضایعات به انبار ضایعات منتقل می‌شود
  4. Zinc/قالب به انبار بازگشت می‌یابد
  5. WIP تسویه می‌شود

## صفحات UI پیشنهادی

1. **داشبورد انبار**: نمایش کلی موجودی همه انبارها
2. **لیست موجودی‌ها**: با فیلتر بر اساس انبار، نوع کالا، مشتری
3. **کارتابل انبار**: جزئیات یک موجودی + تاریخچه تراکنش‌ها
4. **فرم ورود کالا به انبار**
5. **فرم خروج کالا از انبار**
6. **فرم حواله WIP**
7. **گزارش موجودی انباری**

## قوانین تجاری (Business Rules)

> ارجاع: [قوانین تجاری انبار](Knowledge-Base/INV-BIZ-001-Business-Rules.md)

## ارجاعات

- نمودار انبار: [INV-DIA-001-Inventory-Flow](Knowledge-Base/INV-DIA-001-Inventory-Flow.md)
- ماژول زینک: [IDX-ZNC-Overview](../ZincLifecycle/IDX-ZNC-Overview.md)
- ماژول سفارشات: [IDX-ORD-Overview](../OrderManagement/IDX-ORD-Overview.md)
- ماژول تولید: [IDX-PRD-Overview](../Production/IDX-PRD-Overview.md)
- ماژول تحویل: [IDX-DLV-Overview](../Delivery/IDX-DLV-Overview.md)