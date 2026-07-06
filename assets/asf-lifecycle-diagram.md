# ASF Development Lifecycle

```mermaid
flowchart TB
    subgraph "Phase 1-2: Discovery & Requirements"
        A[Idea] --> B[Discovery Report]
        B --> C[Gate 1: Discovery Review]
        C --> D[PRD]
        D --> E[Gate 2: PRD Review]
    end

    subgraph "Phase 3-6: Design"
        E --> F[Architecture Document]
        F --> G[Gate 3: Architecture Review]
        G --> H[Database Design]
        G --> I[API Specification]
        G --> J[UI/UX Specification]
        H --> K[Gate 4: DB Review]
        I --> L[Gate 5: API Review]
        J --> M[Gate 6: UI/UX Review]
    end

    subgraph "Phase 7-8: Planning & Implementation"
        K --> N[Implementation Plan]
        L --> N
        M --> N
        N --> O[Gate 7: Implementation Review]
        O --> P[Working Software]
    end

    subgraph "Phase 9-12: QA & Operations"
        P --> Q[QA Report]
        Q --> R[Gate 8: QA Review]
        R --> S[Deployment Guide]
        S --> T[Gate 9: Deployment Review]
        T --> U[Production Release]
        U --> V[Monitoring & Operations]
        V --> W[Continuous Improvement]
    end

    style A fill:#e1f5fe
    style E fill:#c8e6c9
    style G fill:#c8e6c9
    style K fill:#c8e6c9
    style L fill:#c8e6c9
    style M fill:#c8e6c9
    style O fill:#c8e6c9
    style R fill:#c8e6c9
    style T fill:#c8e6c9
    style U fill:#fff3e0
    style W fill:#f3e5f5
```
