---
doc_type: data_model
status: draft
summary: تعریف موجودیت Warehouse (انبار) در ماژول INV
tags:
  - domain
  - entity
  - warehouse
  - inventory
domain: inventory
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents:
  - "[راهنمای ماژول انبار](../IDX-INV-Overview.md)"
  - "[موجودی انبار](INV-DOM-002-InventoryItem.md)"
aliases:
  - موجودیت Warehouse
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">

# موجودیت Warehouse (انبار)

## جدول فیلدها

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Code | nvarchar(20) | NO | کد انبار (COMP, CUST-A, WIP, SCRAP, FIN) |
| Name | nvarchar(100) | NO | نام انبار |
| Type | varchar(20) | NO | نوع: Company/Customer/WIP/Scrap/Finished |
| OwnerCustomerId | int | YES | شناسه مشتری صاحب (فقط برای انبار امانی) |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |
| UpdatedAt | datetime | YES | آخرین به‌روزرسانی |

## Constraints

- Code باید یکتا باشد (UK)
- OwnerCustomerId → RBAC.Customers.Id (فقط وقتی Type = Customer)
- Check برای Type: IN ('Company', 'Customer', 'WIP', 'Scrap', 'Finished')

## ارجاعات

- [موجودی انبار](INV-DOM-002-InventoryItem.md)
- [قوانین تجاری انبار](INV-BIZ-001-Business-Rules.md)