---
doc_type: diagram
status: draft
summary: فلوچارت فرآیند انبار (Inventory Flow) - ماژول INV
tags: [diagram, flow, inventory]
domain: inventory
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
aliases:
  - فلوچارت انبار
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# فلوچارت فرآیند انبار (Inventory Flow)

این فلوچارت کلیه عملیات ورود و خروج انبار را با تفکیک نوع کالا و صاحب آن نشان می‌دهد.

## معماری انبارهای مجازی

```mermaid
flowchart TB
    subgraph INV [سیستم انبارداری JCG-Core]
        CI[انبار عمومی شرکت<br/>Company Inventory]
        CC[انبار امانی مشتریان<br/>Customer Consignment]
        WIP[انبار مجازی خط تولید<br/>Work in Progress]
        SC[انبار ضایعات<br/>Scrap]
        FIN[انبار محصول نهایی<br/>Finished Goods]
    end
    
    CI -->|فروش به مشتری| CC
    CC -->|حواله برای تولید| WIP
    WIP -->|تولید سالم| FIN
    WIP -->|aatstعات| SC
    
    style CC fill:#74c0fc,stroke:#1971c2
    style WIP fill:#ffd43b,stroke:#f08c00
    style SC fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style FIN fill:#51cf66,stroke:#2f9e44,color:#fff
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

## ارجاعات

- ماژول انبار: [IDX-INV-Overview](../IDX-INV-Overview.md)
- ماژول زینک: [IDX-ZNC-Overview](../../ZincLifecycle/IDX-ZNC-Overview.md)
- فرآیند تولید: [IDX-PRD-Overview](../../Production/IDX-PRD-Overview.md)
