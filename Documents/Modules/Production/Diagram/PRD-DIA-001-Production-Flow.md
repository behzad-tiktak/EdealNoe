---
title: فلوچارت فرآیند تولید
project: JCG-Core
diagram_type: flowchart
tags: [diagram, flow, production, mes]
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
<<<<<<< HEAD:Documents/Modules/Production/Diagram/PRD-DIA-001-Production-Flow.md
# 🏭 فلوچارت فرآیند تولید (Production Flow)
=======
# فلوچارت فرآیند تولید
>>>>>>> a7c121483e5732f9b4a1b2a8298a452fdd6aa1b5:Documents/Modules/Production/Knowledge-Base/PRD-DIA-001-Production-Flow.md

این فلوچارت فرآیند کامل از لحظه تأیید سفارش تا تکمیل تولید و گزارش ضایعات را نشان می‌دهد.

## نمودار اصلی

```mermaid
flowchart TD
    START([سفارش در وضعیت Approved]) --> A[کارتابل مدیر تولید]
    
    A --> B[بررسی سفارش و برنامه‌ریزی]
    B --> C[صدور دستور خروج مواد از انبار]
    
    C --> C1[انباردار: حواله خروج برای تولید]
    C1 --> C2[کاهش موجودی انبار مشتری<br/>افزایش موجودی WIP]
    C2 --> D[تحویل فیزیکی مواد به خط تولید]
    
    D --> E[مدیر تولید: Start مرحله اول]
    E --> F[تغییر وضعیت سفارش: Approved → In Process]
    
    F --> G{ایستگاه کاری فعلی}
    
    G --> G1[چاپ]
    G --> G2[سلفون]
    G --> G3[UV]
    G --> G4[لترپرس]
    G --> G5[برش]
    G --> G6[بسته‌بندی]
    
    G1 & G2 & G3 & G4 & G5 & G6 --> H[اپراتور: Start → In Process]
    H --> I[انجام عملیات]
    I --> J[اپراتور: In Process → In Verify]
    
    J --> K{مدیر تولید:<br/>بررسی کیفیت}
    
    K -->|تأیید| L[وضعیت مرحله: Done]
    K -->|رد| M[وضعیت مرحله: Reject]
    
    M --> M1[برگشت به اپراتور برای اصلاح]
    M1 --> I
    
    L --> N{آیا مرحله آخر است؟}
    N -->|خیر| O[تغییر به ایستگاه بعدی]
    O --> G
    N -->|بله| P[تغییر وضعیت سفارش: Done]
    
    P --> Q[ثبت گزارش تولید]
    Q --> Q1[تعداد تولید سالم]
    Q --> Q2[تعداد ضایعات]
    
    Q1 --> R1[افزایش موجودی محصول نهایی]
    Q2 --> R2[افزایش موجودی انبار ضایعات]
    
    R1 & R2 --> S[تسویه خودکار انبار WIP]
    S --> T[بازگشت زینک/قالب به انبار]
    
    T --> T1[بررسی وضعیت فیزیکی زینک]
    T1 --> T2{وضعیت؟}
    
    T2 -->|سالم/کارکرده| T3[وضعیت زینک: Used<br/>ورود به آرشیو]
    T2 -->|خراب| T4[وضعیت زینک: Damaged<br/>ایجاد تسک امور مشتریان]
    
    T3 & T4 --> U[تغییر وضعیت سفارش به Deliver]
    U --> V{تسویه حساب مشتری؟}
    
    V -->|عدم تسویه| W[Deliver: Block]
    V -->|در حال تسویه| X[Deliver: In Process]
    V -->|تسویه کامل| Y[Deliver: Done]
    
    Y --> Z[صدور مجوز خروج]
    Z --> ZZ[نگهبانی: بررسی مجوز و رهاسازی کالا]
    ZZ --> END([پایان])
    
    style START fill:#51cf66,stroke:#2f9e44,color:#fff
    style END fill:#51cf66,stroke:#2f9e44,color:#fff
    style T4 fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style W fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style Y fill:#51cf66,stroke:#2f9e44,color:#fff
```
## فرآیند مدیریت ضایعات (اصلاحیه پیشنهادی)

این بخش یکی از **اصلاحات کلیدی** نسبت به فرآیند فعلی است:
```mermaid
flowchart LR
    A[انبار مشتری<br/>2000 ورق مقوا] -->|حواله خروج برای تولید| B[انبار WIP<br/>خط تولید]
    B -->|فرآیند تولید| C{گزارش تولید}
    C -->|1900 سالم| D[انبار محصول نهایی]
    C -->|100 ضایعات| E[انبار ضایعات]
    
    E --> F{تعیین تکلیف<br/>طبق قرارداد}
    F -->|ضایعات با مشتری| G[ثبت بدهی مشتری<br/>یا فاکتور ضایعات]
    F -->|ضایعات با شرکت| H[ثبت به عنوان<br/>هزینه سربار]
    
    B -->|پس از گزارش| I[تسویه خودکار<br/>موجودی WIP = 0]
    
    style B fill:#ffd43b,stroke:#f08c00
    style E fill:#ff6b6b,stroke:#c92a2a,color:#fff
    style I fill:#51cf66,stroke:#2f9e44,color:#fff
```
## ماتریس دسترسی ایستگاه‌های کاری

|عملیات|اپراتور|مدیر تولید|منشی|
|---|---|---|---|
|Start مرحله|✅|✅|❌|
|تغییر به In Process|✅|✅|❌|
|تغییر به In Verify|✅|✅|❌|
|تأیید (Done)|❌|✅|❌|
|رد (Reject)|❌|✅|❌|
|صدور دستور خروج مواد|❌|✅|❌|
|ثبت گزارش تولید|❌|✅|❌|

## ارجاعات

- نمودار حالت سفارش: [نمودار حالت سفارش](../OrderManagement/Diagram/ORD-DIA-002-Order-State-Diagram.md)
- نمودار حالت زینک: [نمودار حالت زینک](../ZincLifecycle/Diagram/ZNC-DIA-001-Zinc-State-Diagram.md)
- ماژول تولید: [IDX-PRD-Overview](../IDX-PRD-Overview.md)
- ماژول انبار: [IDX-INV-Overview](../IDX-INV-Overview.md)
- اصلاحات پیشنهادی: [ADR-Root-Proposed-Changes](../../ADR-Root-Proposed-Changes.md)