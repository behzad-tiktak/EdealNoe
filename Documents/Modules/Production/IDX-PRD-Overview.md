---
doc_type: index
status: final
summary: راهنمای جامع ماژول مدیریت خط تولید (MES)
tags: [index, module, production]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# راهنمای ماژول مدیریت خط تولید (Manufacturing Execution System)

**توکن:** `PRD`
**نقش:** ماژول کسب‌وکار (Vertical Module) — مدیریت خط تولید (MES)

این ماژول **مغز متفکر** خط تولید است. تمام عملیات تولید از لحظه شروع تا پایان، با گزارش‌گیری دقیق ضایعات و بازدهی، در این ماژول مدیریت می‌شود. این ماژول پل ارتباطی بین سفارشات، انبار و محصول نهایی است.

## موجودیت‌های اصلی (Entities)

- **ProductionOrder** (سفارش تولید): سفارش تولید متصل به سفارش مشتری
- **ProductionStep** (مراحل تولید): مراحل قابل تنظیم مانند چاپ، سلفون، UV، لترپرس، برش، بسته‌بندی
- **ProductionReport** (گزارش تولید): ثبت آمار تولید، ضایعات و علت آن‌ها
- **WorkStation** (ایستگاه کاری): ایستگاه‌های فیزیکی خط تولید
- **ProductionSchedule** (برنامه‌ریزی تولید): زمان‌بندی تولید با اولویت‌بندی

## قوانین تجاری کلیدی

- شروع تولید فقط با سفارش تأیید شده (Approved)
- اپراتور فقط می‌تواند وضعیت مرحله خود را Start/InProcess/InVerify کند
- تأیید Done/Reject فقط توسط مدیر تولید
- گزارش تولید و تسویه WIP در پایان هر سفارش الزامی است
- خرابی زینک در حین تولید → Hold سفارش + Damaged زینک + تسک امور مشتریان

## ارجاعات

- فلوچارت تولید: [PRD-DIA-001-Production-Flow](Knowledge-Base/PRD-DIA-001-Production-Flow.md)
- ماژول سفارشات: [IDX-ORD-Overview](../OrderManagement/IDX-ORD-Overview.md)
- ماژول انبار: [IDX-INV-Overview](../Inventory/IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../ZincLifecycle/IDX-ZNC-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../../ADR-Root-Proposed-Changes.md)