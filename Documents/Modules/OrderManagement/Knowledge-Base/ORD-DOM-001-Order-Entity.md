---
doc_type: data_model
status: final
summary: تعریف موجودیت اصلی سفارش در سیستم
tags: [data, entity, order]
domain: order-management
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت سفارش (Order Entity)

این موجودیت اصلی‌ترین بخش در ماژول مدیریت سفارشات است که وضعیت سفارش، زمان‌بندی‌ها و اطلاعات کلیدی را نگهداری می‌کند.

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderNumber | string | شماره سفارش |
| CustomerId | int | شناسه مشتری |
| Status | enum | وضعیت سفارش |
| CreatedAt | datetime | تاریخ ایجاد |
