---
doc_type: data_model
status: final
summary: تعریف موجودیت ProductionOrder در ماژول PRD
tags: [data, entity, production]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ProductionOrder (سفارش تولید)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| OrderId | int | NO | شناسه سفارش والد (FK به ORD.Order.Id) |
| ProductionStartDate | datetime | NO | تاریخ شروع تولید |
| ProductionEndDate | datetime | YES | تاریخ پایان تولید |
| Status | varchar(20) | NO | وضعیت: Approved/InProcess/Hold/Done |
| ProductionManagerId | int | NO | مدیر تولید مسئول (FK به RBAC.Users.Id) |
| TotalInputQuantity | int | YES | مقدار ورودی از انبار (WIP) |
| TotalOutputQuantity | int | YES | مقدار تولید سالم |
| TotalWasteQuantity | int | YES | مقدار ضایعات |
| WastePercentage | decimal(5,2) | YES | درصد ضایعات |
| Notes | nvarchar(max) | YES | توضیحات |
| CreatedAt | datetime | NO | تاریخ ایجاد |

## Constraints

- OrderId → ORD.Order.Id (Cascade on delete: No)
- ProductionManagerId → RBAC.Users.Id (Restrict on delete)
- Check برای Status: IN ('Approved', 'InProcess', 'Hold', 'Done')

## ارجاعات

- [مراحل تولید](PRD-DOM-002-ProductionStep.md)
- [گزارش تولید](PRD-DOM-003-ProductionReport.md)
- [راهنمای ماژول تولید](../IDX-PRD-Overview.md)