---
doc_type: data_model
status: final
summary: تعریف موجودیت ExitGateLog در ماژول DLV
tags: [data, entity, gate-log]
domain: delivery
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ExitGateLog (گزارش نگهبانی)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| ExitPermissionId | int | NO | شناسه مجوز (FK به DLV.ExitPermission.Id) |
| GateKeeperId | int | NO | نگهبان (FK به RBAC.Users.Id) |
| ExitDateTime | datetime | NO | زمان خروج |
| VehiclePlate | nvarchar(20) | YES | شماره پلاک وسیله نقلیه |
| DriverName | nvarchar(100) | YES | نام راننده |
| DriverNationalId | nvarchar(20) | YES | کد ملی راننده |
| Notes | nvarchar(max) | YES | توضیحات |

## Constraints

- ExitPermissionId → DLV.ExitPermission.Id (Cascade on delete: No)
- GateKeeperId → RBAC.Users.Id (Restrict on delete)

## ارجاعات

- [مجوز خروج](DLV-DOM-002-ExitPermission.md)
- [راهنمای ماژول تحویل](../IDX-DLV-Overview.md)