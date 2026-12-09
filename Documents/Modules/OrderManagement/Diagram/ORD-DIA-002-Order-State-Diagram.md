---
title: نمودار حالت سفارش
project: JCG-Core
diagram_type: state
tags: [diagram, state, order]
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# 🔄 نمودار حالت سفارش (Order State Diagram)

این نمودار چرخه حیات کامل یک سفارش از لحظه ثبت تا تحویل نهایی را نشان می‌دهد.

## توضیح حالت‌ها

| حالت | توضیح |
|-------|--------|
| `Standby` | وضعیت اولیه - سفارش در حال تهیه پیش‌نویس |
| `Pending Approval` | نقص در مواد اولیه (مقوا یا زینک) - منتظر تأمین |
| `Approved` | تمام مواد اولیه تأمین شده - آماده ورود به تولید |
| `In Process` | در حال تولید (حداقل یک مرحله Start شده) |
| `Hold - Material Issue` | توقف به دلیل مشکل در مواد (مثل خرابی زینک) |
| `Done` | تولید تکمیل شده - آماده تحویل |
| `Deliver - Block` | عدم تسویه حساب - خروج ممنوع |
| `Deliver - In Process` | در حال تسویه |
| `Deliver - Done` | تسویه کامل - مجاز به خروج |
| `Cancelled` | سفارش لغو شده |

## نمودار Mermaid

```mermaid
stateDiagram-v2
    [*] --> Standby : ثبت پیش‌نویس
    
    Standby --> PendingApproval : ثبت نهایی<br/>مواد اولیه ناقص
    Standby --> Approved : ثبت نهایی<br/>مواد اولیه کامل
    
    PendingApproval --> Approved : تأمین مواد اولیه<br/>(مقوا/زینک)
    PendingApproval --> Cancelled : لغو سفارش
    
    Approved --> InProcess : مدیر تولید<br/>Start مرحله اول
    Approved --> HoldMaterial : خرابی زینک/مواد
    
    InProcess --> HoldMaterial : خرابی زینک<br/>در حین تولید
    InProcess --> Done : تکمیل تمام مراحل
    
    HoldMaterial --> Approved : جایگزینی مواد/زینک
    HoldMaterial --> Cancelled : عدم امکان ادامه
    
    Done --> DeliverBlock : عدم تسویه
    Done --> DeliverInProcess : در حال تسویه
    Done --> DeliverDone : تسویه کامل
    
    DeliverBlock --> DeliverInProcess : شروع تسویه
    DeliverInProcess --> DeliverDone : تسویه کامل
    DeliverInProcess --> DeliverBlock : توقف تسویه
    
    DeliverDone --> [*] : تحویل به مشتری<br/>خروج از کارخانه
    
    Cancelled --> [*]
    
    note right of PendingApproval
        سفارش در این حالت
        قابلیت ورود به تولید
        را ندارد
    end note
    
    note right of HoldMaterial
        قفل سیستمی فعال
        نیاز به تعیین تکلیف
    end note
    
    note right of DeliverDone
        تنها حالتی که
        نگهبانی اجازه خروج
        کالا را می‌دهد
    end note

```
## ماتریس انتقال‌های مجاز

|از \ به|Standby|Pending|Approved|InProcess|Hold|Done|Deliver*|Cancelled|
|---|---|---|---|---|---|---|---|---|
|**Standby**|-|✅|✅|❌|❌|❌|❌|✅|
|**Pending**|❌|-|✅|❌|❌|❌|❌|✅|
|**Approved**|❌|❌|-|✅|✅|❌|❌|❌|
|**InProcess**|❌|❌|❌|-|✅|✅|❌|❌|
|**Hold**|❌|❌|✅|❌|-|❌|❌|✅|
|**Done**|❌|❌|❌|❌|❌|-|✅|❌|
|**Deliver***|❌|❌|❌|❌|❌|❌|✅|❌|

## قوانین تجاری (Business Rules)

1. **BR-01**: انتقال از `Pending Approval` به `In Process` **مستقیماً** ممکن نیست.
2. **BR-02**: انتقال از `In Process` به `Done` فقط زمانی مجاز است که **تمام مراحل** وضعیت `Done` داشته باشند.
3. **BR-03**: وضعیت‌های `Deliver` فقط برای سفارش‌های `Done` قابل دسترسی هستند.
4. **BR-04**: فقط نقش‌های `مدیر تولید` و `مدیر ارشد` می‌توانند وضعیت `Deliver` را تغییر دهند.
5. **BR-05**: هر انتقال وضعیت باید در Audit Log ثبت شود.

## ارجاعات

- فرآیند ثبت سفارش: [فلوچارت ثبت سفارش](Order-Registration-Flow.md)
- ماژول سفارشات: [IDX-ORD-Overview](../IDX-ORD-Overview.md)
- تعامل با زینک: [نمودار حالت زینک](../ZincLifecycle/Diagram/ZNC-DIA-001-Zinc-State-Diagram.md)