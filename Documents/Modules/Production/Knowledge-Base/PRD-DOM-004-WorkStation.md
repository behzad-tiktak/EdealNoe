---
doc_type: data_model
status: final
summary: تعریف موجودیت WorkStation در ماژول PRD
tags: [data, entity, workstation]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت WorkStation (ایستگاه کاری)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| Code | nvarchar(20) | NO | کد ایستگاه |
| Name | nvarchar(100) | NO | نام (چاپ، سلفون، UV، ...) |
| StepType | varchar(20) | NO | نوع مرحله‌ای که انجام می‌دهد |
| OperatorId | int | YES | اپراتور مسئول (FK به RBAC.Users.Id) |
| IsActive | bit | NO | فعال/غیرفعال |
| CreatedAt | datetime | NO | تاریخ ایجاد |

## Constraints

- Code باید یکتا باشد (UK)
- OperatorId → RBAC.Users.Id (Set NULL on delete)
- Check برای StepType: IN ('Printing', 'Lamination', 'UV', 'Letterpress', 'Cutting', 'Packing')

## ارجاعات

- [مراحل تولید](PRD-DOM-002-ProductionStep.md)
- [راهنمای ماژول تولید](../IDX-PRD-Overview.md)