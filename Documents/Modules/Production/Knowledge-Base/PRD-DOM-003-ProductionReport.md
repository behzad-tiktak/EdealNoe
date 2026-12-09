---
doc_type: data_model
status: final
summary: تعریف موجودیت ProductionReport در ماژول PRD
tags: [data, entity, production-report]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ProductionReport (گزارش تولید)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| ProductionOrderId | int | NO | شناسه سفارش تولید (FK به PRD.ProductionOrder.Id) |
| ReportDate | datetime | NO | تاریخ گزارش |
| InputQuantity | int | NO | مقدار ورودی (از WIP) |
| OutputQuantity | int | NO | مقدار تولید سالم |
| WasteQuantity | int | NO | مقدار ضایعات |
| WasteReason | nvarchar(200) | YES | علت ضایعات (از لیست) |
| WasteOwner | varchar(10) | NO | ضایعات با کیست: Customer/Company |
| Notes | nvarchar(max) | YES | توضیحات |
| ReportedByUserId | int | NO | گزارش‌دهنده (FK به RBAC.Users.Id) |
| CreatedAt | datetime | NO | تاریخ ثبت |

## Constraints

- ProductionOrderId → PRD.ProductionOrder.Id (Cascade on delete: No)
- ReportedByUserId → RBAC.Users.Id (Restrict on delete)
- Check برای WasteOwner: IN ('Customer', 'Company')
- Check برای موازنه: InputQuantity = OutputQuantity + WasteQuantity + ReturnQuantity

## ارجاعات

- [سفارش تولید](PRD-DOM-001-ProductionOrder.md)
- [راهنمای ماژول تولید](../IDX-PRD-Overview.md)