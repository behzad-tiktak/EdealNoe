---
doc_type: architecture
status: final
summary: فلوچارت فرآیند تولید در ماژول PRD
tags: [diagram, flow, production]
domain: production
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# فلوچارت فرآیند تولید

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
    E --> F[تغییر وضعیت سفارش: Approved → InProcess]

    F --> G{ایستگاه کاری فعلی}

    G --> G1[چاپ]
    G --> G2[سلفون]
    G --> G3[UV]
    G --> G4[لترپرس]
    G --> G5[برش]
    G --> G6[بسته‌بندی]

    G1 & G2 & G3 & G4 & G5 & G6 --> H[اپراتور: Start → InProcess]
    H --> I[انجام عملیات]
    I --> J[اپراتور: InProcess → InVerify]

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
    V -->|در حال تسویه| X[Deliver: InProcess]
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

## ارجاعات

- [قوانین تجاری تولید](PRD-BIZ-001-Business-Rules.md)
- [راهنمای ماژول تولید](../IDX-PRD-Overview.md)
- [ماژول سفارشات](../../OrderManagement/IDX-ORD-Overview.md)
- [ماژول انبار](../../Inventory/IDX-INV-Overview.md)
- [ماژول زینک](../../ZincLifecycle/IDX-ZNC-Overview.md)