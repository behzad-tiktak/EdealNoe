---
doc_type: data_model
status: final
summary: تعریف موجودیت ProductionStep در ماژول PRD
tags: [data, entity, production-step]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ProductionStep (مراحل تولید)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| ProductionOrderId | int | NO | شناسه سفارش تولید (FK به PRD.ProductionOrder.Id) |
| StepType | varchar(20) | NO | نوع مرحله: Printing/Lamination/UV/Letterpress/Cutting/Packing |
| StepName | nvarchar(100) | YES | نام مرحله (قابل تنظیم) |
| StepOrder | int | NO | ترتیب مرحله |
| Status | varchar(20) | NO | وضعیت: Pending/Start/InProcess/InVerify/Done/Reject |
| AssignedOperatorId | int | YES | اپراتور مسئول (FK به RBAC.Users.Id) |
| WorkStationId | int | YES | ایستگاه کاری (FK به PRD.WorkStation.Id) |
| StartedAt | datetime | YES | زمان شروع |
| CompletedAt | datetime | YES | زمان تکمیل |
| VerifiedAt | datetime | YES | زمان تأیید |
| VerifiedByUserId | int | YES | تأییدکننده (FK به RBAC.Users.Id) |
| RejectedAt | datetime | YES | زمان رد |
| RejectReason | nvarchar(500) | YES | دلیل رد |
| Notes | nvarchar(max) | YES | توضیحات |

## Constraints

- ProductionOrderId → PRD.ProductionOrder.Id (Cascade on delete: No)
- AssignedOperatorId → RBAC.Users.Id (Set NULL on delete)
- VerifiedByUserId → RBAC.Users.Id (Set NULL on delete)
- WorkStationId → PRD.WorkStation.Id (Set NULL on delete)
- Check برای StepType: IN ('Printing', 'Lamination', 'UV', 'Letterpress', 'Cutting', 'Packing')
- Check برای Status: IN ('Pending', 'Start', 'InProcess', 'InVerify', 'Done', 'Reject')

## ارجاعات

- [سفارش تولید](PRD-DOM-001-ProductionOrder.md)
- [راهنمای ماژول تولید](../IDX-PRD-Overview.md)