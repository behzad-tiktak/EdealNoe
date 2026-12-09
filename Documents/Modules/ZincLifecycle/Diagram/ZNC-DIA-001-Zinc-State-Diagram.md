---
title: نمودار حالت زینک و قالب
project: JCG-Core
diagram_type: state
tags: [diagram, state, zinc, mold, critical]
---
<<<<<<< HEAD:Documents/Modules/ZincLifecycle/Diagram/ZNC-DIA-001-Zinc-State-Diagram.md
# 🔧 نمودار حالت زینک و قالب (Zinc/Mold State Diagram)
=======
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# نمودار حالت زینک و قالب (Zinc/Mold State Diagram)
>>>>>>> a7c121483e5732f9b4a1b2a8298a452fdd6aa1b5:Documents/Modules/ZincLifecycle/Knowledge-Base/ZNC-DIA-001-Zinc-State-Diagram.md

این نمودار یکی از **حیاتی‌ترین** بخش‌های سیستم است. زینک و قالب به عنوان **سرمایه امانی مشتری** نزد شرکت نگهداری می‌شوند و چرخه حیات آن‌ها باید با دقت کامل ردیابی شود.

## حالت‌های زینک

| حالت | توضیح | قابل استفاده در سفارش؟ |
|-------|--------|--------------------------|
| `New` | تازه ثبت شده (از مشتری یا ساخت داخل) | ✅ بله |
| `Archived` | سالم در انبار آرشیو | ✅ بله |
| `In Production` | در حال استفاده در خط تولید | ❌ (قفل شده) |
| `Used` | کارکرده سالم - بازگشته به انبار | ✅ بله |
| `Damaged` | خراب - نیاز به تعیین تکلیف | ❌ **قفل سیستمی** |
| `Scrap` | اسقاط - خارج شده از چرخه | ❌ **قفل سیستمی** |

## نمودار Mermaid

```mermaid
stateDiagram-v2
    [*] --> New : ثبت اولیه<br/>(ورود از مشتری یا ساخت)
    
    New --> Archived : تأیید سلامت<br/>ورود به انبار
    New --> Damaged : خرابی در بدو ورود
    
    Archived --> InProduction : خروج برای تولید<br/>(دستور مدیر تولید)
    Archived --> Scrap : اسقاط توسط مدیر
    
    InProduction --> Used : پایان تولید<br/>وضعیت: سالم/کارکرده
    InProduction --> Damaged : خرابی در حین تولید
    
    Used --> InProduction : استفاده مجدد<br/>در سفارش جدید
    Used --> Scrap : اسقاط
    Used --> [*] : تحویل به مشتری<br/>(خروج دائم)
    
    Damaged --> Scrap : تصمیم به اسقاط
    Damaged --> [*] : تحویل به مشتری<br/>(برای تعیین تکلیف خارج)
    
    Scrap --> [*]
    
    note right of Damaged
        🔴 قفل سیستمی فعال
        هیچ سفارشی نمی‌تواند
        این زینک را انتخاب کند
    end note
    
    note right of InProduction
        زینک در این حالت
        در انبار موجود نیست
        و در خط تولید است
    end note
    
    note right of Archived
        وضعیت پیش‌فرض
        برای زینک‌های سالم
        در انبار
    end note
```
## سناریوی خرابی زینک در حین تولید

این سناریو یکی از مهم‌ترین موارد است که در مصاحبه مطرح شد:
```mermaid
sequenceDiagram
    participant OP as اپراتور چاپ
    participant SYS as سیستم
    participant MP as مدیر تولید
    participant WH as انباردار
    participant CS as امور مشتریان
    participant CU as مشتری

    OP->>OP: متوجه خرابی زینک می‌شود
    OP->>SYS: گزارش خرابی زینک کد X
    SYS->>SYS: تغییر وضعیت سفارش به Hold
    SYS->>SYS: تغییر وضعیت زینک به Damaged
    SYS->>MP: نوتیفیکیشن: خرابی زینک در سفارش Y
    SYS->>CS: تسک: تماس با مشتری برای تعیین تکلیف
    
    CS->>CU: تماس: زینک شما خراب شده
    CU-->>CS: تصمیم‌گیری
    
    alt مشتری زینک جدید می‌آورد
        CU->>WH: تحویل زینک جدید
        WH->>SYS: ثبت زینک جدید (New)
        SYS->>SYS: سفارش Y به Approved باز می‌گردد
    else مشتری زینک جایگزین از آرشیو می‌خواهد
        CS->>SYS: انتخاب زینک جایگزین
        SYS->>SYS: سفارش Y به Approved باز می‌گردد
    else مشتری سفارش را لغو می‌کند
        CS->>SYS: لغو سفارش Y
        SYS->>SYS: سفارش Y به Cancelled
    end
    
    opt زینک خراب تحویل مشتری داده می‌شود
        CU->>WH: مراجعه برای دریافت زینک خراب
        WH->>SYS: ثبت خروج زینک Damaged به مشتری
        SYS->>SYS: زینک از سیستم خارج می‌شود
    end
```
## قفل‌های سیستمی (System Locks)

### قفل ۱: جلوگیری از انتخاب زینک خراب

```
IF Zinc.Status IN (Damaged, Scrap)
THEN BlockOrderAssignment()
     ShowError("⛔ زینک انتخابی در وضعیت غیرقابل استفاده است")
```
### قفل ۲: جلوگیری از حضور همزمان زینک در دو مکان
```
IF Zinc.CurrentLocation IS NOT NULL
THEN BlockNewAssignment()
     ShowError("زینک در حال حاضر در [مکان] قرار دارد")
```
### قفل ۳: الزام به ثبت وضعیت پس از بازگشت از تولید
```
IF Zinc.WasInProduction AND Zinc.ReturnedToWarehouse
THEN REQUIRE PhysicalStatusCheck(New, Used, Damaged)
```
## ارجاعات

- نمودار حالت سفارش: [نمودار حالت سفارش](../OrderManagement/Diagram/ORD-DIA-002-Order-State-Diagram.md)
- ماژول زینک: [IDX-ZNC-Overview](../IDX-ZNC-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../../ADR-Root-Proposed-Changes.md)