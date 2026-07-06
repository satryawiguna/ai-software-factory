# Artifact Dependency Matrix

Version: 1.0.0

Status: Draft

---

# Overview

This document defines the dependency relationships between all ASF engineering artifacts.

Understanding these dependencies is essential for:

- Ordering the engineering workflow correctly
- Ensuring no artifact is produced before its inputs are ready
- Identifying parallel work opportunities
- Impact analysis when an artifact changes

---

# Dependency Map

```mermaid
flowchart LR
  DISC[Discovery Report]
  PRD[PRD]
  ARCH[Architecture Document]
  DB[Database Design]
  API[API Specification]
  ASYNC[Async API Spec]
  UI[UI/UX Specification]
  PLAN[Implementation Plan]
  TEST[Test Plan]
  DEPLOY[Deployment Guide]
  CODE[Working Software]
  QR[Quality Report]

  DISC --> PRD
  PRD --> ARCH
  ARCH --> DB
  ARCH --> API
  ARCH --> UI
  ARCH --> ASYNC
  DB --> API
  DB --> PLAN
  API --> PLAN
  API --> TEST
  UI --> PLAN
  ASYNC --> PLAN
  PLAN --> CODE
  TEST --> QR
  CODE --> QR
  DEPLOY -.->|"parallel"| CODE
```

---

# Dependency Table

| Artifact              | Depends On                             | Produced By           | Consumed By                                                 |
| --------------------- | -------------------------------------- | --------------------- | ----------------------------------------------------------- |
| Discovery Report      | —                                      | Business Analyst      | Product Manager                                             |
| PRD                   | Discovery Report                       | Product Manager       | Solution Architect, UX Designer                             |
| Architecture Document | PRD                                    | Solution Architect    | Database Architect, API Architect, UX Designer, DevOps Lead |
| Database Design       | Architecture Document                  | Database Architect    | API Architect, Backend Lead                                 |
| API Specification     | Architecture Document, Database Design | API Architect         | Frontend Lead, Backend Lead, QA Lead                        |
| Async API Spec        | Architecture Document                  | API Architect         | Backend Lead, DevOps Lead                                   |
| UI/UX Specification   | PRD, Architecture Document             | UX Designer           | Frontend Lead                                               |
| Implementation Plan   | Architecture, DB, API, UI              | Frontend/Backend Lead | Development Team                                            |
| Test Plan             | PRD, API Spec, UI Spec                 | QA Lead               | QA Team, Development Team                                   |
| Deployment Guide      | Architecture Document                  | DevOps Lead           | Operations Team                                             |
| Working Software      | Implementation Plan                    | Development Team      | QA Lead                                                     |
| Quality Report        | Test Plan, Working Software            | QA Lead               | Project Sponsor, Artifact Owner                             |

---

# Parallel Work Opportunities

The following artifact groups can be produced in parallel after their shared dependency is approved:

| After                          | Parallel Group                                                                            |
| ------------------------------ | ----------------------------------------------------------------------------------------- |
| Architecture Document Approved | Database Design, API Specification, Async API Spec, UI/UX Specification, Deployment Guide |
| API Specification Approved     | Implementation Plan (Backend), Test Plan (can begin API tests)                            |
| UI/UX Specification Approved   | Implementation Plan (Frontend)                                                            |
| Implementation Plan Approved   | Working Software (Frontend), Working Software (Backend)                                   |

---

# Change Impact Analysis

When an artifact changes, the following downstream artifacts are potentially affected:

| Changed Artifact      | Potentially Affected                                        |
| --------------------- | ----------------------------------------------------------- |
| Discovery Report      | PRD (goals, scope)                                          |
| PRD                   | Architecture (requirements), UI (personas)                  |
| Architecture Document | DB (entities), API (endpoints), UI (layout), Deploy (infra) |
| Database Design       | API (schemas), Plan (tasks)                                 |
| API Specification     | Plan (implementation), Test (test cases)                    |
| UI/UX Specification   | Plan (frontend tasks)                                       |
| Implementation Plan   | Working Software                                            |
| Test Plan             | Quality Report                                              |

---

# Version Compatibility

When consuming an artifact downstream, the consumer should record which version of the upstream artifact was used:

```
Consumed: Architecture Document v1.2.0
Database Design v1.0.0 was built against Architecture Document v1.2.0
```

This enables traceability when upstream artifacts change.
