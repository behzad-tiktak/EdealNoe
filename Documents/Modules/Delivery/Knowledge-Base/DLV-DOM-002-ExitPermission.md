---
doc_type: data_model
status: final
summary: تعریف موجودیت ExitPermission در ماژول DLV
tags: [data, entity, exit-permission]
domain: delivery
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت ExitPermission (مجوز خروج)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| PermissionNumber | nvarchar(50) | NO | شماره مجوز (مثل EXIT-1403-00123) |
| DeliveryOrderId | int | NO | شناسه سفارش تحویل (FK به DLV.DeliveryOrder.Id) |
| ExitType | varchar(20) | NO | نوع خروج: Product/Zinc/Mold/Waste/Other |
| ItemDescription | nvarchar(500) | YES | شرح کالا/محصول |
| Quantity | int | YES | تعداد/مقدار |
| IssuedAt | datetime | NO | تاریخ صدور |
| IssuedByUserId | int | NO | صادرکننده (FK به RBAC.Users.Id) |
| ValidUntil | datetime | NO | اعتبار مجوز (مثلاً ۲۴ ساعت) |
| IsUsed | bit | NO | آیا استفاده شده؟ |
| UsedAt | datetime | YES | زمان استفاده |
| GateKeeperId | int | YES | نگهبان تأییدکننده (FK به RBAC.Users.Id) |

## Constraints

- PermissionNumber باید یکتا باشد (UK)
- DeliveryOrderId → DLV.DeliveryOrder.Id (Cascade on delete: No)
- IssuedByUserId → RBAC.Users.Id (Restrict on delete)
- GateKeeperId → RBAC.Users.Id (Set NULL on delete)
- Check برای ExitType: IN ('Product', 'Zinc', 'Mold', 'Waste', 'Other')

## ارجاعات

- [سفارش تحویل](DLV-DOM-001-DeliveryOrder.md)
- [گزارش نگهبانی](DLV-DOM-003-ExitGateLog.md)
- [راهنمای ماژول تحویل](../IDX-DLV-Overview.md)