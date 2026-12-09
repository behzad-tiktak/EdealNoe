---
doc_type: data_model
status: draft
summary: تعریف موجودیت Permissions در ماژول RBAC
tags: [data, entity, permission]
domain: rbac
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت Permissions (دسترسی‌ها)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Category | nvarchar(20) | NO | دسته‌بندی (مثل ORDER, ZINC, DELIVERY) |
| Action | nvarchar(20) | NO | عملیات (مثل CREATE, ASSIGN, GRANT_EXIT) |
| Description | nvarchar(500) | YES | توضیحات دسترسی |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |

## فرمت دسترسی (Category.Action)

دسترسی‌ها به صورت `Category.Action` تعریف می‌شوند. مثال:

| دسترسی | توضیح |
|--------|--------|
| ORDER.CREATE | ثبت سفارش جدید |
| ORDER.APPROVE | تأیید سفارش |
| ZINC.ASSIGN | تخصیص زینک به سفارش |
| ZINC.RELEASE | بازگشت زینک به انبار |
| DELIVERY.GRANT_EXIT | صدور مجوز خروج |
| DELIVERY.VALIDATE | اعتبارسنجی مجوز در نگهبانی |
| INV.WAREHOUSE_IN | ورود کالا به انبار |
| INV.WAREHOUSE_OUT | خروج کالا از انبار |
| PRD.START_PRODUCTION | شروع تولید |
| PRD.VERIFY_STEP | تأیید مرحله تولید |

## Constraints

- ترکیب (Category, Action) باید یکتا باشد (UK)

## ارجاعات

- [نقش‌ها](RBAC-DOM-003-Roles.md)
