---
doc_type: data_model
status: draft
summary: تعریف موجودیت InventoryItem (موجودی انبار) در ماژول INV
tags:
  - domain
  - entity
  - inventory-item
  - stock
domain: inventory
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classization: internal
related_documents:
  - "[راهنمای ماژول انبار](../IDX-INV-Overview.md)"
  - "[موجودیت انبار](INV-DOM-001-Warehouse.md)"
aliases:
  - موجودی انبار
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت InventoryItem (موجودی انبار)

## جدول فیلدها

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| WarehouseId | int | NO | شناسه انبار (FK به Warehouse.Id) |
| MaterialId | int | NO | شناسه کالا |
| Quantity | decimal(18,3) | NO | مقدار موجود |
| Unit | varchar(20) | NO | واحد: Bundle/Sheet/Kilogram/Piece/Barrel |
| BatchNumber | nvarchar(50) | YES | شماره بچ (برای ردیابی) |
| EntryDate | datetime | NO | تاریخ ورود |
| ExpiryDate | datetime | YES | تاریخ انقضا (در صورت وجود) |
| CreatedAt | datetime | NO | تاریخ ثبت |
| UpdatedAt | datetime | YES | آخرین تغییر |

## Constraints

- WarehouseId → INV.Warehouse.Id (Cascade on delete: No)
- Check برای Unit: IN ('Bundle', 'Sheet', 'Kilogram', 'Piece', 'Barrel')
- Index on (WarehouseId, MaterialId) برای جستجوی سریع موجودی

## ارجاعات

- [موجودیت انبار](INV-DOM-001-Warehouse.md)
- [تراکنش انبار](INV-DOM-003-InventoryTransaction.md)