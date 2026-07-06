# ASF Agent Architecture

```mermaid
flowchart TB
    subgraph Product["Product Department"]
        PM[Product Manager]
        BA[Business Analyst]
        UX[UX Designer]
    end

    subgraph Engineering["Engineering Department"]
        SA[Solution Architect]
        DA[Database Architect]
        AA[API Architect]
        FL[Frontend Lead]
        BL[Backend Lead]
    end

    subgraph Quality["Quality Department"]
        QA[QA Lead]
        SL[Security Lead]
    end

    subgraph Operations["Operations Department"]
        DL[DevOps Lead]
        TW[Technical Writer]
    end

    subgraph Products["Key Artifacts"]
        PRD[PRD]
        ARCH[Architecture Document]
        DB[Database Design]
        API[API Specification]
        UI[UI/UX Specification]
        PLAN[Implementation Plan]
        TEST[Test Plan]
        DEPLOY[Deployment Guide]
        QR[Quality Report]
    end

    BA -->|"Discovery Report"| PM
    PM -->|"PRD"| SA
    PM -->|"PRD"| UX
    SA -->|"Architecture"| DA
    SA -->|"Architecture"| AA
    SA -->|"Architecture"| DL
    DA -->|"DB Design"| AA
    DA -->|"DB Design"| BL
    AA -->|"API Spec"| FL
    AA -->|"API Spec"| BL
    UX -->|"UI Spec"| FL
    FL -->|"Frontend Plan"| PLAN
    BL -->|"Backend Plan"| PLAN
    QA -->|"Test Plan"| TEST
    QA -->|"QA Report"| QR
    DL -->|"Deploy Guide"| DEPLOY

    PRD -.- PM
    ARCH -.- SA
    DB -.- DA
    API -.- AA
    UI -.- UX
    DEPLOY -.- DL
```
