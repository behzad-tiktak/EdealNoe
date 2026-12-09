---
doc_type: data_model
status: draft
summary: تعریف موجودیت UserRoles در ماژول RBAC
tags: [data, entity, user-role]
domain: rbac
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت UserRoles (نقش‌های کاربر)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی (IDENTITY) |
| UserId | int | NO | شناسه کاربر (FK به RBAC.Users.Id) |
| RoleId | int | NO | شناسه نقش (FK به RBAC.Roles.Id) |
| IsActive | bit | NO | فعال/غیرفعال |
| AssignedAt | datetime | NO | تاریخ تخصیص |
| AssignedByUserId | int | YES | کاربر تخصیص‌دهنده (FK به RBAC.Users.Id) |

## Constraints

- UserId → RBAC.Users.Id (Cascade on delete)
- RoleId → RBAC.Roles.Id (Cascade on delete)
- ترکیب (UserId, RoleId) باید یکتا باشد (UK)

## ارجاعات

- [کاربران](RBAC-DOM-002-Users.md)
- [نقش‌ها](RBAC-DOM-003-Roles.md)
