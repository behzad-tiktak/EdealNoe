---
doc_type: index
status: draft
summary: راهنمای جامع ماژول RBAC - پلتפורم مدیریت کاربران و دسترسی‌ها
tags: [index, module, rbac, platform]
domain: rbac
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# راهنمای ماژول RBAC (Platform)

**توکن:** `RBAC`
**نقش:** ماژول پلتفرم (Platform Module) — مدیریت کاربران، نقش‌ها، گروه‌ها و دسترسی‌ها

این ماژول هسته نظارت‌کننده بر تمام ماژول‌ها است. هر ماژول عمودی (Vertical Module) صرفاً از طریق RBAC، کاربران را به سیستم وصل می‌کند.

## موجودیت‌های اصلی (Entities)

- **Customers**: مشتریان پلتفرم (مالک-origin انبارهای امانی)
- **Users**: کاربران سیستم
- **Roles**: نقش‌های سیستم (مثل FinanceManager, ProductionManager, ...)
- **Permissions**: دسترسی‌های سیستم (مثل Order.Create, Zinc.Assign, Delivery.GrantExit)
- **UserRoles**: تعداد کاربران و نقش‌ها (Many-to-Many)

## نکات مهم

- هر ماژول عمودی (ORD, INV, PRD, DLV, ZNC) به RBAC برای اعتبارسنجی کاربران و دسترسی‌ها ارجاع می‌دهد.
- نام‌گذاری Foreign Keyها در ماژول‌های عمودی به جدول‌های RBAC. Users و RBAC. Customers انجام می‌شود.
- این مستندات نسخه اولیه هستند و ممکن است بعد از یکپارچه‌سازی با سیستم RBAC اصلی تغییر کنند.

## ارجاعات

- [راهنمای ماژول‌ها](../../IDX-Modules-Overview.md)