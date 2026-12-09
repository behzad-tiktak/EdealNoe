---
doc_type: architecture
status: final
summary: نمودار حالت سفارشات
tags: [diagram, state, order]
domain: order-management
created: 2026-12-05
updated: 2026-12-05
author: Team Leader
security_classification: internal
related_documents: []
version: 1
---
<link rel="stylesheet" href="/EdealNoe/Documents/css/custom.css">
# نمودار حالت سفارش

این نمودار چرخه حیات سفارش را نشان می‌دهد.

```mermaid
stateDiagram-v2
    Standby --> PendingApproval
    PendingApproval --> Approved
    Approved --> InProcess
    InProcess --> Done
    Done --> DeliverDone
```
