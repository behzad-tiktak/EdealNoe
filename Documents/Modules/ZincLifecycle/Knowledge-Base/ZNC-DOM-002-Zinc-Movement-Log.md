---
doc_type: data_model
status: draft
summary: تعریف موجودیت ZincMovementLog (تاریخچه حرکات زینک) در ماژول ZNC
tags:
  - domain
  - entity
  - zinc-movement
  - audit-log
  - zinc
domain: zinc-lifecycle
created: 2026-12-04
updated: 2026-12-04
author: Team Leader
security_classification: internal
related_documents:
  - "[[IDX-ZNC-Overview|راهنمای ماژول زینک]]"
  - "[[ZNC-DOM-001-Zinc-Asset-Entity|موجودیت ZincAsset]]"
aliases:
  - تاریخچه حرکات زینک
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ZincMovementLog (تاریخچه حرکات زینک)

## جدول فیلدها

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی (IDENTITY) |
| ZincId | int | NO | شناسه زینک (FK به ZincAsset.Id) |
| FromStatus | varchar(20) | NO | وضعیت قبلی (New/Archived/InProduction/Used/Damaged/Scrap) |
| ToStatus | varchar(20) | NO | وضعیت جدید (New/Archived/InProduction/Used/Damaged/Scrap) |
| FromLocation | varchar(100) | YES | محل قبلی |
| ToLocation | varchar(100) | YES | محل جدید |
| RelatedOrderId | int | YES | شناسه سفارش مرتبط (FK به OrderManagement.Order.Id) |
| ChangedByUserId | int | NO | کاربر تغییردهنده (FK به RBAC.Users.Id) |
| ChangedAt | datetime | NO | زمان تغییر (تاریخ و ساعت دقیق) |
| Notes | varchar(max) | YES | توضیحات مجانب |

##Constraints

- ZincId → ZincAsset.Id (Cascade on delete: No)
- RelatedOrderId → OrderManagement.Order.Id (Set NULL on delete)
- ChangedByUserId → RBAC.Users.Id (Restrict on delete)
- Index on (ZincId, ChangedAt) برای جستجوی تاریخچه
- Index on (RelatedOrderId) برای جستجوی حرکات یک سفارش

## Audit Log

تمام سطرهای این جدول **غیرقابل حذف** هستند. هر تغییر وضعیت زینک باید در این جدول ثبت شود.

## ارجاعات

- [[ZNC-DOM-001-Zinc-Asset-Entity|موجودیت ZincAsset]]
- [[ZNC-BIZ-001-Business-Rules|قوانین تجاری زینک]]