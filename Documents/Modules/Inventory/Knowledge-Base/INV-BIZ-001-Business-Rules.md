---
doc_type: business-rules
status: draft
summary: قوانین تجاری ماژول انبارداری چندمکانی (INV)
tags: [business-rules, inventory, warehouse]
domain: inventory
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
aliases:
  - قوانین تجاری انبار
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# قوانین تجاری انبار (INV Business Rules)

## قوانین اصلی

### BR-INV-01: فیلدهای اجباری ورود به انبار
```
WHEN InsertInventoryReceipt
  REQUIRE:
    - OwnerCustomerId (صاحب کالا)
    - MaterialType (نوع کالا)
    - Dimensions (ابعاد - طول × عرض)
    - Grammage (گرماژ - اگر کاغذ است)
    - Quantity (مقدار)
    - Unit (واحد: بند/ورق/کیلوگرم)
    - DriverNumber (شماره راننده)
    - TransactionDate (تاریخ)
  
  IF ANY FIELD IS NULL
    THEN ShowError("تمام فیلدهای اجباری هستند")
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

### BR-INV-04: تفکیک انبار مصرفی و بازگشتی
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
