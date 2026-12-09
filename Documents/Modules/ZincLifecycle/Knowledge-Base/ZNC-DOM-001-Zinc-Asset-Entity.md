---
doc_type: data_model
status: draft
summary: تعریف موجودیت ZincAsset (زینک/قالب) در ماژول ZNC
tags:
  - domain
  - entity
  - zinc-asset
  - zinc
  - mold
domain: zinc-lifecycle
created: 2026-12-04
updated: 2026-12-04
author: Team Leader
security_classification: internal
related_documents:
  - "[راهنمای ماژول زینک](../IDX-ZNC-Overview.md)"
  - "[تاریخچه حرکات زینک](ZNC-DOM-002-Zinc-Movement-Log.md)"
aliases:
  - موجودیت ZincAsset
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ZincAsset (زینک/قالب)

## جدول فیلدها

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Code | string | NO | کد یکتا (مثل Z-1403-00123) |
| Type | varchar(10) | NO | نوع: Zinc / Mold |
| OwnerCustomerId | int | NO | شناسه مشتری صاحب |
| Size | varchar(20) | NO | ابعاد: TwoSheet (50x70) / FourSheet (100x70) |
| ColorCount | int | YES | تعداد رنگ (۱ تا ۵) |
| Status | varchar(20) | NO | وضعیت: New/Archived/InProduction/Used/Damaged/Scrap |
| CurrentLocation | varchar(100) | YES | محل فعلی (انبار/خط تولید/...) |
| CurrentOrderId | int | YES | شناسه سفارش فعلی (FK به OrderManagement) |
| CreatedAt | datetime | NO | تاریخ ثبت |
| LastStatusChangeAt | datetime | YES | آخرین تغییر وضعیت |

## قفل‌های سیستمی (System Locks)

### قفل ۱: جلوگیری از انتخاب زینک خراب

```csharp
IF Zinc.Status IN ('Damaged', 'Scrap') THEN BlockOrderAssignment()
ShowError("⛔ زینک انتخابی در وضعیت غیرقابل استفاده است")
```

### قفل ۲: جلوگیری از حضور همزمان در دو مکان

```csharp
IF Zinc.CurrentLocation IS NOT NULL THEN BlockNewAssignment()
ShowError("زینک در حال حاضر در [مکان] قرار دارد")
```

### قفل ۳: الزام بررسی فیزیکی پس از بازگشت

```csharp
IF Zinc.WasInProduction = 1 AND Zinc.ReturnedToWarehouse = 1 THEN REQUIRE PhysicalStatusCheck('New', 'Used', 'Damaged')
```

## ارجاعات

- [قوانین تجاری زینک](ZNC-BIZ-001-Business-Rules.md)
- [ماژول سفارشات](../../OrderManagement/IDX-ORD-Overview.md) (برای CurrentOrderId)