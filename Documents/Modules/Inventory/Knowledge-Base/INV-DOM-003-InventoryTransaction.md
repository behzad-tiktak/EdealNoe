---
doc_type: data_model
status: draft
summary: تعریف موجودیت InventoryTransaction (تراکنش انبار) در ماژول INV
tags:
  - domain
  - entity
  - inventory-transaction
  - audit-log
domain: inventory
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents:
  - "[راهنمای ماژول انبار](../IDX-INV-Overview.md)"
  - "[موجودی انبار](INV-DOM-002-InventoryItem.md)"
aliases:
  - تراکنش انبار
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت InventoryTransaction (تراکنش انبار)

## جدول فیلدها

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی (IDENTITY) |
| InventoryItemId | int | NO | شناسه موجودی (FK) |
| TransactionType | varchar(20) | NO | نوع: In/Out/Transfer/Adjustment |
| Quantity | decimal(18,3) | NO | مقدار تراکنش |
| FromWarehouseId | int | YES | انباری که از آن خارج شد |
| ToWarehouseId | int | YES | انباری که به آن وارد شد |
| RelatedOrderId | int | YES | سفارش مرتبط |
| ReferenceNumber | nvarchar(100) | YES | شماره مرجع (فاکتور، околه) |
| ChangedByUserId | int | NO | کاربر تغییردهنده |
| ChangedAt | datetime | NO | زمان تغییر |
| Notes | nvarchar(max) | YES | توضیحات |

## Constraints

- InventoryItemId → INV.InventoryItem.Id (Restrict on delete)
- FromWarehouseId → INV.Warehouse.Id (Set NULL on delete)
- ToWarehouseId → INV.Warehouse.Id (Set NULL on delete)
- RelatedOrderId → ORD.Order.Id (Set NULL on delete)
- ChangedByUserId → RBAC.Users.Id (Restrict on delete)
- Check برای TransactionType: IN ('In', 'Out', 'Transfer', 'Adjustment')
- Index on (InventoryItemId, ChangedAt) برای تاریخچه
- Index on (RelatedOrderId) برای جستجوی تراکنش‌های یک سفارش

## Audit Log

تمام سطرهای این جدول **غیرقابل حذف** هستند. هر تراکنش انبار باید در این جدول ثبت شود.

## ارجاعات

- [موجودی انبار](INV-DOM-002-InventoryItem.md)
- [قوانین تجاری انبار](INV-BIZ-001-Business-Rules.md)