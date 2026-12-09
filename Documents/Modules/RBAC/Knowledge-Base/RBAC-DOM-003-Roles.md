---
doc_type: data_model
status: draft
summary: تعریف موجودیت Roles در ماژول RBAC
tags: [data, entity, role]
domain: rbac
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت Roles (نقش‌ها)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Name | nvarchar(50) | NO | نام نقش (مثل FinanceManager) |
| Description | nvarchar(500) | YES | توضیحات نقش |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |
| UpdatedAt | datetime | YES | آخرین به‌روزرسانی |

## نقش‌های پیش‌فرض

| نقش | توضیح |
|------|--------|
| Secretary | منشی / امور مشتریان |
| ProductionManager | مدیر تولید |
| WarehouseKeeper | انباردار |
| FinanceManager | مدیر ارشد / مالی |
| GateKeeper | نگهبانی |
| MachineOperator | اپراتور ایستگاه کاری |
| CEO | مدیر عامل |

## Constraints

- Name باید یکتا باشد (UK)

## ارجاعات

- [دسترسی‌ها](RBAC-DOM-004-Permissions.md)
