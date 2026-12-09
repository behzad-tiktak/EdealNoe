---
doc_type: standard
status: final
summary: فهرست ماژول‌های فعال سیستم JCG-Core با توکن پایدار و نقش هر ماژول
tags:
  - index
  - modules
  - overview
domain: infrastructure
created: 2026-12-04
updated: 2026-12-04
author: Team Leader
security_classification: internal
aliases:
  - راهنمای ماژول‌ها
  - Module Index
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# راهنمای ماژول‌ها (Modules Overview)

این فایل فهرست toutes ماژول‌های فعال سیستم JCG-Core است. هر ماژول یک **توکن پایدار تمام‌بزرگ** دارد که در نام‌گذاری فایل‌ها و اسکریپت‌های پایگاه‌داده استفاده می‌شود.

## فهرست ماژول‌ها

| توکن | ماژول | نقش | پوشه در Documentation |
|------|-------|------|------------------------|
| RBAC | RBAC | پلتفرم (Platform Module) — مدیریت کاربران، نقش‌ها و دسترسی‌ها | Modules/RBAC |
| CNT | Content | ماژول کسب‌وکار (Vertical Module) — مدیریت محتوای سایت | Modules/Content |
| INV | Inventory | ماژول کسب‌وکار (Vertical Module) — انبارداری چندمکانی | Modules/Inventory |
| REQ | Request Engine | ماژول کسب‌وکار (Vertical Module) — موتور مدیریت فرآیند درخواست‌ها | Modules/Request |
| ZNC | ZincLifecycle | ماژول کسب‌وکار (Vertical Module) — چرخه حیات زینک و قالب | Modules/ZincLifecycle |
| ORD | OrderManagement | ماژول کسب‌وکار (Vertical Module) — مدیریت سفارشات | Modules/OrderManagement |
| PRD | Production | ماژول کسب‌وکار (Vertical Module) — مدیریت خط تولید (MES) | Modules/Production |
| DLV | Delivery | ماژول کسب‌وکار (Vertical Module) — تحویل و مجوز خروج | Modules/Delivery |

## قوانین اضافه کردن ماژول جدید

1. توکن باید دو یا سه‌ حرفی و با حروف بزرگ باشد (استثنا: KB, DD, US, RB)
2. توکن پیشنهاد شده نباید با موارد موجود تداخل داشته باشد
3. تغییر در این سند ثبت و به تیم اطلاع‌رسانی شود
4. هر ماژول جدید باید پوشه‌های `Knowledge-Base` و `Database` در مسیر `Documentation/Modules/[MODULE]/` داشته باشد

## ارجاعات

- [نمای کلی پروژه](../IDX-Root-Overview.md)