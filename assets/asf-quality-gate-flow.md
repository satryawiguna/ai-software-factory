# ASF Quality Gate Flow

```mermaid
flowchart TD
    A[Artifact Created] --> B[Identify Gate]
    B --> C[Load Checklist]
    C --> D[Validate Artifact]
    D --> E{Passes Checklist?}

    E -->|Yes| F[Score Quality Dimensions]
    E -->|No| G[Document Findings]
    F --> G

    G --> H[Produce Quality Report]
    H --> I{Make Decision}

    I -->|Approved| J[Baseline Artifact]
    I -->|Approved w/ Recs| J
    I -->|Revision Required| K[Return to Owner]
    I -->|Rejected| K

    J --> L[Notify Downstream Consumers]
    K --> M[Track Revisions]
    M --> N[Re-submit]
    N --> D

    subgraph Scoring["Quality Dimensions (1-5)"]
        D1[Completeness]
        D2[Accuracy]
        D3[Consistency]
        D4[Traceability]
        D5[Clarity]
        D6[Security]
        D7[Performance]
        D8[Testability]
    end

    F -.-> Scoring
```
