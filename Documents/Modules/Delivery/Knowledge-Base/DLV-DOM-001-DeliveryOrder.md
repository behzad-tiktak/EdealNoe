---
doc_type: data_model
status: final
summary: تعریف موجودیت DeliveryOrder در ماژول DLV
tags: [data, entity, delivery]
domain: delivery
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت DeliveryOrder (سفارش تحویل)

| فیلد | نوع | nullable | توضیح |
|-------|------|----------|--------|
| Id | int | NO | کلید اصلی |
| OrderId | int | NO | شناسه سفارش والد (FK به ORD.Order.Id) |
| DeliveryStatus | varchar(20) | NO | وضعیت: Block/InProcess/Done/Denied |
| TotalAmount | decimal(18,2) | NO | مبلغ کل سفارش |
| PaidAmount | decimal(18,2) | NO | مبلغ پرداخت شده |
| RemainingAmount | decimal(18,2) | NO | مبلغ باقی‌مانده |
| PaymentStatus | varchar(20) | NO | وضعیت پرداخت: Unpaid/Partial/Paid |
| HasBouncedCheck | bit | NO | آیا چک برگشتی دارد |
| CreditLimit | decimal(18,2) | YES | سقف اعتبار مشتری |
| CreditUsed | decimal(18,2) | YES | اعتبار استفاده شده |
| CreditRemaining | decimal(18,2) | YES | اعتبار باقی‌مانده |
| ExitPermissionGranted | bit | NO | مجوز خروج صادر شده |
| ExitPermissionDate | datetime | YES | تاریخ صدور مجوز |
| GrantedByUserId | int | YES | کاربر صادرکننده مجوز |
| DeliveryDate | datetime | YES | تاریخ تحویل به مشتری |
| ReceivedByCustomer | nvarchar(100) | YES | نام تحویل‌گیرنده |
| NationalId | nvarchar(20) | YES | کد ملی تحویل‌گیرنده |
| Signature | nvarchar(max) | YES | امضای دیجیتال/تصویر |
| Notes | nvarchar(max) | YES | توضیحات |

## Constraints

- OrderId → ORD.Order.Id (Cascade on delete: No)
- GrantedByUserId → RBAC.Users.Id (Set NULL on delete)
- Check برای DeliveryStatus: IN ('Block', 'InProcess', 'Done', 'Denied')
- Check برای PaymentStatus: IN ('Unpaid', 'Partial', 'Paid')

## ارجاعات

- [مجوز خروج](DLV-DOM-002-ExitPermission.md)
- [راهنمای ماژول تحویل](../IDX-DLV-Overview.md)