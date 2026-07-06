# Agent Handoff Orchestration

Version: 1.0.0

Status: Draft

---

# Overview

This document orchestrates how ASF agents hand off work across the 12-phase lifecycle. It maps which agent produces which artifact, who consumes it, and what quality gate validates the handoff.

---

# Handoff Sequence

```mermaid
flowchart LR
  BA[Business Analyst] -->|Discovery Report| PM[Product Manager]
  PM -->|PRD| SA[Solution Architect]
  PM -->|PRD| UX[UX Designer]
  SA -->|Architecture| DA[Database Architect]
  SA -->|Architecture| AA[API Architect]
  SA -->|Architecture| UX
  SA -->|Architecture| DL[DevOps Lead]
  DA -->|DB Design| AA
  DA -->|DB Design| BL[Backend Lead]
  AA -->|API Spec| FL[Frontend Lead]
  AA -->|API Spec| BL
  AA -->|API Spec| QA[QA Lead]
  UX -->|UI Spec| FL
  FL -->|Frontend Plan| DEV[Dev Team]
  BL -->|Backend Plan| DEV
  QA -->|Test Plan| DEV
  DEV -->|Working Software| QA
  QA -->|QA Report| DL
  DL -->|Deploy Guide| OPS[Operations]
```

---

# Full Handoff Table

| From               | To                 | Artifact                     | Gate        |
| ------------------ | ------------------ | ---------------------------- | ----------- |
| Business Analyst   | Product Manager    | Discovery Report             | Gate 1      |
| Product Manager    | Solution Architect | PRD                          | Gate 2      |
| Product Manager    | UX Designer        | PRD                          | Gate 2      |
| Solution Architect | Database Architect | Architecture Document        | Gate 3      |
| Solution Architect | API Architect      | Architecture Document        | Gate 3      |
| Solution Architect | UX Designer        | Architecture Document        | Gate 3      |
| Solution Architect | DevOps Lead        | Architecture Document        | Gate 3      |
| Database Architect | API Architect      | Database Design              | Gate 4      |
| Database Architect | Backend Lead       | Database Design              | Gate 4      |
| API Architect      | Frontend Lead      | API Specification            | Gate 5      |
| API Architect      | Backend Lead       | API Specification            | Gate 5      |
| API Architect      | QA Lead            | API Specification            | Gate 5      |
| UX Designer        | Frontend Lead      | UI/UX Specification          | Gate 6      |
| Frontend Lead      | Development Team   | Frontend Implementation Plan | Gate 7      |
| Backend Lead       | Development Team   | Backend Implementation Plan  | Gate 7      |
| QA Lead            | Development Team   | Test Plan                    | Gate 7      |
| Development Team   | QA Lead            | Working Software             | Code Review |
| QA Lead            | DevOps Lead        | QA Report                    | Gate 8      |
| DevOps Lead        | Operations Team    | Deployment Guide             | Gate 9      |

---

# Handoff Rules

1. **Only approved artifacts may be handed off.** See `contracts/agent-handoff-protocol.md`.
2. **Each handoff triggers the next workflow phase.** No phase starts until its input artifacts are approved.
3. **If revision is required**, the artifact returns to its owner. Downstream consumers must wait for re-approval.
4. **Parallel handoffs are supported.** After Architecture is approved, DB, API, UX, and DevOps can work in parallel.
5. **Changes to upstream artifacts** trigger impact analysis. See `contracts/artifact-dependency-matrix.md`.

---

# Parallel Work Groups

| Trigger                               | Parallel Group                                       |
| ------------------------------------- | ---------------------------------------------------- |
| Architecture Approved (Gate 3)        | DB Design + API Design + UX Design + Deploy Planning |
| API Spec Approved (Gate 5)            | Frontend Plan + Backend Plan + Test Plan (API tests) |
| UI Spec Approved (Gate 6)             | Frontend Plan + Test Plan (UI tests)                 |
| Implementation Plan Approved (Gate 7) | Frontend Dev + Backend Dev (parallel)                |

---

# Role Consolidation Mapping

When roles are consolidated (see `agents/role-consolidation-guide.md`), the handoffs simplify accordingly:

| Tier           | Handoffs                                            |
| -------------- | --------------------------------------------------- |
| **Solo**       | Engineer produces all artifacts (internal handoffs) |
| **Small Team** | PM → Engineer → DevOps (3 handoffs)                 |
| **Standard**   | Full handoff chain (12+ handoffs)                   |
| **Full**       | Full handoff chain with sub-specialization          |

---

# See Also

- `contracts/agent-handoff-protocol.md` — Handoff message format
- `contracts/artifact-dependency-matrix.md` — Full dependency map
- `contracts/quality-gate-interface.md` — Gate execution interface
