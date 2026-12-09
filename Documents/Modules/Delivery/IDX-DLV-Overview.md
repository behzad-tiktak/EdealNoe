---
doc_type: index
status: final
summary: راهنمای جامع ماژول تحویل و مجوز خروج
tags: [index, module, delivery]
domain: delivery
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# راهنمای ماژول تحویل و مجوز خروج (Delivery & Gate Control)

**توکن:** `DLV`
**نقش:** ماژول کسب‌وکار (Vertical Module) — مدیریت تحویل، مجوز خروج و کنترل درب

این ماژول **دروازه نهایی** خروج کالا از کارخانه است. تمام کنترل‌های مالی، اعتبارسنجی مشتری و مجوزهای قانونی در این ماژول انجام می‌شود. اشتباه در این ماژول می‌تواند منجر به خروج کالای بدون تسویه یا اختلافات مالی شود.

## موجودیت‌های اصلی (Entities)

- **DeliveryOrder** (سفارش تحویل): وضعیت تحویل، مبالغ و تسویه حساب
- **DeliveryLog** (تاریخچه تحویل): ثبت تغییرات وضعیت تحویل
- **CustomerCredit** (اعتبار مشتری): سقف اعتبار بر اساس ارزش انبار امانی
- **ExitPermission** (مجوز خروج): مجوز خروج با QR Code و اعتبار ۲۴ ساعته
- **ExitGateLog** (گزارش نگهبانی): ثبت خروج در درب با اطلاعات راننده و پلاک

## قوانین تجاری کلیدی

- وضعیت Deliver فقط برای سفارش‌های Done قابل دسترسی است
- زیرحالت‌های Deliver: Block / InProcess / Done / Denied
- فقط مدیران ارشد/مالی می‌توانند وضعیت تحویل را تغییر دهند
- مجوز خروج فقط با تسویه کامل صادر می‌شود
- نگهبانی فقط با مجوز معتبر و تطابق تعداد بسته‌ها اجازه خروج می‌دهد

## ارجاعات

- ماژول سفارشات: [IDX-ORD-Overview](../OrderManagement/IDX-ORD-Overview.md)
- ماژول انبار: [IDX-INV-Overview](../Inventory/IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../ZincLifecycle/IDX-ZNC-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../../ADR-Root-Proposed-Changes.md)
- سوالات باز: [KB-Root-Open-Questions](../../KB-Root-Open-Questions.md)