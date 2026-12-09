---
doc_type: data_model
status: draft
summary: تعریف موجودیت Customers در ماژول RBAC
tags: [data, entity, customer]
domain: rbac
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت Customers (مشتریان)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| CustomerCode | nvarchar(20) | NO | کد مشتری (یکتا) |
| Name | nvarchar(100) | NO | نام مشتری |
| ContactName | nvarchar(100) | YES | نام تماس |
| Phone | nvarchar(20) | YES | تلفن |
| Address | nvarchar(max) | YES | آدرس |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |
| UpdatedAt | datetime | YES | آخرین به‌روزرسانی |

## Constraints

- CustomerCode باید یکتا باشد (UK)

## ارجاعات

- [زینک](../../ZincLifecycle/Knowledge-Base/ZNC-DOM-001-Zinc-Asset-Entity.md) (OwnerCustomerId)
- [انبار](../../Inventory/Knowledge-Base/INV-DOM-001-Warehouse.md) (OwnerCustomerId)
- [سفارش](../../OrderManagement/Knowledge-Base/ORD-DOM-001-Order-Entity.md) (CustomerId)
