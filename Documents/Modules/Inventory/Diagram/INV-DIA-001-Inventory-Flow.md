---
title: فلوچارت فرآیند انبار
project: JCG-Core
diagram_type: flowchart
tags: [diagram, flow, inventory]
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# 📦 فلوچارت فرآیند انبار (Inventory Flow)

این فلوچارت کلیه عملیات ورود و خروج انبار را با تفکیک نوع کالا و صاحب آن نشان می‌دهد.

## معماری انبارهای مجازی

```mermaid
flowchart TB
    subgraph INV [سیستم انبارداری JCG-Core]
        direction TB
        
        subgraph CI [انبار عمومی شرکت]
            CI1[مقوای قابل فروش]
            CI2[مواد مصرفی عمومی]
        end
        
        subgraph CC [انبار امانی مشتریان]
            CC1[(مشتری A)]
            CC2[(مشتری B)]
            CC3[(مشتری C)]
            CC4[... سایر مشتریان]
        end
        
        subgraph WIP [انبار مجازی خط تولید]
            WIP1[مواد در حال مصرف]
        end
        
        subgraph SC [انبار ضایعات]
            SC1[ضایعات قابل فروش]
            SC2[ضایعات اسقاط]
        end
        
        subgraph ZA [آرشیو زینک و قالب]
            ZA1[زینک‌های فعال]
            ZA2[قالب‌های فعال]
        end
    end
    
    CI -->|فروش به مشتری| CC
    CC -->|حواله برای تولید| WIP
    WIP -->|گزارش تولید| SC
    WIP -->|تولید سالم| FIN[انبار محصول نهایی]
    
    style CC fill:#74c0fc,stroke:#1971c2
    style WIP fill:#ffd43b,stroke:#f08c00
    style SC fill:#ff6b6b,stroke:#c92a2a,color:#fff
```

## فرآیند ورود به انبار
```mermaid
flowchart TD
    START([ورود کالا به شرکت]) --> A{نوع کالا؟}
    
    A -->|مقوا / مواد مصرفی| B{صاحب کالا؟}
    A -->|زینک / قالب| C[فرآیند اختصاصی زینک]
    
    B -->|متعلق به شرکت| D[ورود به انبار عمومی شرکت]
    B -->|متعلق به مشتری| E[ورود به انبار امانی مشتری]
    
    D --> F[ثبت رسید انبار]
    E --> F
    
    F --> F1[ثبت اطلاعات اجباری:<br/>صاحب، نوع، برند، فروشنده،<br/>ابعاد، گرماژ، مقدار، راننده]
    F1 --> F2[ثبت تاریخ و ساعت ورود]
    F2 --> F3[به‌روزرسانی داشبورد انبار]
    F3 --> END1([پایان ورود])
    
    C --> C1[ثبت اولیه توسط انباردار]
    C1 --> C2[تأیید توسط مدیر تولید]
    C2 --> C3[تخصیص کد یکتا]
    C3 --> C4[وضعیت: New]
    C4 --> C5[ورود به آرشیو زینک]
    C5 --> END2([پایان])
    
    style START fill:#51cf66,stroke:#2f9e44,color:#fff
    style C fill:#74c0fc,stroke:#1971c2
```

## فرآیند خروج از انبار
```mermaid
flowchart TD
    START([درخواست خروج]) --> A{نوع خروج؟}
    
    A -->|خروج برای تولید| B[مدیر تولید: صدور دستور]
    A -->|خروج برای مشتری| C[مجوز مدیران ارشد]
    
    B --> D{نوع کالا؟}
    D -->|مصرفی - مقوا| E[حواله خروج مواد]
    D -->|بازگشتی - زینک| F[حواله خروج زینک]
    
    E --> E1[کاهش موجودی انبار مشتری]
    E1 --> E2[افزایش موجودی WIP]
    E2 --> E3[تحویل فیزیکی به خط تولید]
    E3 --> END1([پایان])
    
    F --> F1[بررسی وضعیت زینک]
    F1 --> F2{زینک در انبار موجود است؟}
    F2 -->|بله| F3[ثبت خروج با کد یکتا]
    F2 -->|خیر| ERR[⛔ خطا: زینک در انبار نیست]
    F3 --> F4[تغییر وضعیت زینک: In Production]
    F4 --> F5[تحویل به خط تولید]
    F5 --> END1
    
    C --> G{نوع کالا؟}
    G -->|محصول نهایی| H[بررسی وضعیت Deliver]
    G -->|زینک امانی| I[بررسی مجوز خروج زینک]
    G -->|ضایعات| J[بررسی مجوز خروج ضایعات]
    
    H --> H1{Deliver = Done؟}
    H1 -->|بله| H2[صدور مجوز خروج محصول]
    H1 -->|خیر| ERR2[⛔ مجوز خروج صادر نشده]
    
    I --> I1[بررسی صاحب زینک]
    I1 --> I2[صدور مجوز خروج زینک]
    
    J --> J1[ثبت خروج ضایعات]
    
    H2 & I2 & J1 --> K[نگهبانی: اسکن مجوز]
    K --> L[رهاسازی کالا]
    L --> END2([پایان])
    
    style ERR fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style ERR2 fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style START fill:#51cf66,stroke:#2f9e44,color:#fff
```
## اصل کلیدی: عدم امکان حذف arbitrary
```mermaid
flowchart LR
    A[ثبت اشتباه در انبار] --> B{انباردار متوجه شد}
    B -->|در همان روز| C[ثبت سند اصلاحی]
    B -->|بعد از بستن روز| D[ثبت سند معکوس + سند جدید]
    
    C --> E[ثبت در Audit Log]
    D --> E
    
    E --> F[موجودی نهایی صحیح می‌شود<br/>اما سابقه تغییرات حفظ می‌گردد]
    
    style F fill:#51cf66,stroke:#2f9e44,color:#fff
```
## ارجاعات

- ماژول انبار: [IDX-INV-Overview](../IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../ZincLifecycle/IDX-ZNC-Overview.md)
- فرآیند تولید: [فلوچارت فرآیند تولید](../Production/Diagram/PRD-DIA-001-Production-Flow.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../../ADR-Root-Proposed-Changes.md)
