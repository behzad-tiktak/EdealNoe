---
doc_type: data_model
status: draft
summary: تعریف موجودیت Users در ماژول RBAC
tags: [data, entity, user]
domain: rbac
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت Users (کاربران)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Username | nvarchar(50) | NO | نام کاربری (یکتا) |
| PasswordHash | nvarchar(256) | NO | هش رمز عبور |
| FullName | nvarchar(100) | NO | نام کامل |
| Email | nvarchar(100) | YES | ایمیل |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |
| UpdatedAt | datetime | YES | آخرین به‌روزرسانی |

## Constraints

- Username باید یکتا باشد (UK)

## ارجاعات

- [حرکات زینک](../../ZincLifecycle/Knowledge-Base/ZNC-DOM-002-Zinc-Movement-Log.md) (ChangedByUserId)
- [تراکنش انبار](../../Inventory/Knowledge-Base/INV-DOM-003-InventoryTransaction.md) (ChangedByUserId)
