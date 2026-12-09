---
doc_type: index
status: final
summary: راهنمای جامع پروژه JCG-Core - نمای کلی
tags: [index, project, overview]
domain: infrastructure
created: 2026-12-06
updated: 2026-12-06
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# 🎯 نمای کلی پروژه JCG-Core

## 🎯 هدف پروژه

طراحی و پیاده‌سازی یک **سیستم یکپارچه مدیریت چاپ و بسته‌بندی** که جایگزین کلیه سیستم‌های جزیره‌ای فعلی (حسابداری سنتی، انبار دستی و بایگانی فیزیکی زینک و ...) را جایگزین می‌کند. این سیستم به عنوان **Single Source of Truth** برای کلیه عملیات کسب‌وکار عمل خواهد کرد.

## دامنه پروژه

- ماژول‌های سیستم:
  - [مدیریت سفارشات](Modules/OrderManagement/IDX-ORD-Overview.md)
  - [انبارداری چندمکانی](Modules/Inventory/IDX-INV-Overview.md)
  - [چرخه حیات زینک و قالب](Modules/ZincLifecycle/IDX-ZNC-Overview.md)
  - [مدیریت خط تولید (MES)](Modules/Production/IDX-PRD-Overview.md)
  - [تحویل و مجوز خروج](Modules/Delivery/IDX-DLV-Overview.md)

## نمودارهای کلیدی

- [نمودار حالت سفارش](Modules/OrderManagement/Diagram/ORD-DIA-002-Order-State-Diagram.md)
- [نمودار حالت زینک](Modules/ZincLifecycle/Diagram/ZNC-DIA-001-Zinc-State-Diagram.md)
- [فلوچارت ثبت سفارش](Modules/OrderManagement/Diagram/ORD-DIA-001-Order-Registration-Flow.md)
- [فلوچارت فرآیند تولید](Modules/Production/Diagram/PRD-DIA-001-Production-Flow.md)
- [فلوچارت فرآیند انبار](Modules/Inventory/Diagram/INV-DIA-001-Inventory-Flow.md)

## وضعیت فعلی

- ✅ مصاحبه با مشتری انجام شده
- ✅ استخراج سناریوهای کسب‌وکار
- ✅ طراحی اولیه فرآیندهای اصلاح‌شده
- 🔄 **در انتظار تأیید رسمی مشتری بر روی [اصلاحات پیشنهادی](ADR-Root-Proposed-Changes.md)**
- ⏳ طراحی دیتابیس
- ⏳ شروع پیاده‌سازی

## نقش‌های کلیدی سیستم

| نقش | مسئولیت اصلی |
|------|---------------|
| منشی / اپراتور ثبت سفارش | ثبت اولیه سفارش، بررسی موجودی، پاسخگویی به مشتری |
| مدیر تولید | برنامه‌ریزی، صدور دستور کار، نظارت بر خط |
| انباردار | ثبت ورود/خروج کالا، مدیریت انبار امانی مشتری |
| نگهبانی | بررسی مجوز خروج و تحویل کالا |
| مدیر ارشد / مالی | تسویه حساب و مجوز خروج نهایی |
| منشی | ثبت سفارشات و کامنت‌ها |
| مدیر ارشد / مالی | بررسی وضعیت تحویل و صدور مجوز خروج |

## اصل حاکم بر طراحی

> **"سیستم باید جلوی اشتباه را بگیرد، نه اینکه فقط آن را ثبت کند."**

---

## ارجاعات

- [مدیریت سفارشات](Modules/OrderManagement/IDX-ORD-Overview.md)
- [انبارداری چندمکانی](Modules/Inventory/IDX-INV-Overview.md)
- [چرخه حیات زینک و قالب](Modules/ZincLifecycle/IDX-ZNC-Overview.md)
- [مدیریت خط تولید (MES)](Modules/Production/IDX-PRD-Overview.md)
- [تحویل و مجوز خروج](Modules/Delivery/IDX-DLV-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](ADR-Root-Proposed-Changes.md)
- سوالات باز: [KB-Root-Open-Questions](KB-Root-Open-Questions.md)