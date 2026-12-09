---
doc_type: data_model
status: final
summary: تعریف موجودیت سطرهای سفارش
tags: [data, entity, order-line]
domain: order-management
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# موجودیت سطر سفارش (Order Line Entity)

این موجودیت برای مدیریت انواع مختلف کاغذ و ابعاد آن‌ها در یک سفارش واحد طراحی شده است.

| فیلد | نوع | توضیح |
|-------|------|--------|
| Id | int | کلید اصلی |
| OrderId | int | شناسه سفارش والد |
| PaperTypeId | int | نوع کاغذ |
| RawQuantity | int | تعداد ورق خام |
