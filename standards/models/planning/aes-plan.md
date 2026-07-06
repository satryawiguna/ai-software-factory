# AES-PLAN: Implementation Plan Specification

Version: 1.0.0

Status: Draft

---

# Overview

AES-PLAN defines the required structure, metadata, engineering objects, quality criteria, and relationships for Implementation Plan artifacts within the AI Software Factory.

Every Implementation Plan produced within ASF must conform to this specification.

---

# Purpose

The Implementation Plan artifact exists to:

- Translate approved specifications (Architecture, DB, API, UI) into actionable engineering tasks.
- Define frontend and backend implementation scope, sequencing, and dependencies.
- Provide sprint-ready tasks that development teams can execute.
- Establish clear acceptance criteria for each implementation unit.

---

# Ownership

| Role              | Responsibility                         |
| ----------------- | -------------------------------------- |
| **Frontend Lead** | Owner for frontend implementation plan |
| **Backend Lead**  | Owner for backend implementation plan  |

---

# Required Metadata

```yaml
---
asf_artifact:
  name: "[Project Name] — Implementation Plan"
  version: "1.0.0-draft.1"
  status: "Draft"
  specification: "AES-PLAN v1.0.0"
  owner: "Frontend Lead / Backend Lead"
  reviewers:
    - "Solution Architect"
    - "QA Lead"
  consumers:
    - "Development Team"
    - "QA Lead"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
    - "Database Design (AES-DB)"
    - "API Specification (AES-API)"
    - "UI/UX Specification (AES-UI)"
  related_artifacts:
    - "Test Plan (AES-TEST)"
  quality_gate: "Gate 7 — Implementation Review"
---
```

---

# Required Sections

## 1. Implementation Overview

Summarize the implementation scope.

Must include:

- **Scope**: What is being built (frontend, backend, or both)
- **Technology stack**: Languages, frameworks, libraries, tools
- **Prerequisites**: Setup required before starting (dependencies, environment)
- **Estimated effort**: High-level effort estimate (story points, engineering hours, or sprints)

## 2. Folder / Module Structure

Define the code organization.

Must include:

- **Directory tree**: Canonical folder structure for frontend and/or backend
- **Module responsibilities**: What each module contains
- **Naming conventions**: File naming, component naming, module naming

## 3. Implementation Phases

Break the implementation into ordered phases or sprints.

Each phase must include:

- **Phase name**: e.g., "Phase 1: Authentication & User Management"
- **Dependencies**: What must be completed before this phase
- **Tasks**: Ordered list of implementation tasks
- **Estimated duration**: Time or story point estimate
- **Acceptance criteria**: What "done" means for this phase

## 4. Task Breakdown

Define granular implementation tasks.

Each task must include:

- **ID**: Unique identifier (e.g., FE-001, BE-001)
- **Title**: Short description
- **Description**: Detailed implementation notes
- **Type**: Frontend / Backend / Database / Infrastructure / Integration
- **Dependencies**: Task IDs that must be completed first
- **Effort**: Estimate (hours or story points)
- **Acceptance Criteria**: Conditions for task completion
- **References**: Links to relevant spec sections (API endpoint, DB table, UI component)

## 5. State Management (Frontend)

Define how frontend state is managed.

Must include:

- **State management approach**: Context API, Redux, Zustand, etc.
- **Data fetching strategy**: React Query, SWR, RTK Query, etc.
- **Cache invalidation**: How/when cached data is refreshed

## 6. Service Layer (Backend)

Define backend service organization.

Must include:

- **Service boundaries**: Service classes/modules and their responsibilities
- **Data access layer**: Repository/DAL patterns
- **Business logic layer**: How business rules are enforced
- **External integrations**: How third-party services are called

## 7. Error Handling Strategy

Define how errors are handled in code.

Must include:

- **Frontend**: Error boundaries, error states, toast notifications, fallback UI
- **Backend**: Global exception handlers, structured error responses, logging

## 8. Testing Strategy

Define what tests will be written during implementation.

Must include:

- **Unit tests**: What will be unit tested, framework, coverage target
- **Integration tests**: Key integration scenarios
- **E2E tests**: Critical user flows (if applicable)
- **Test data**: How test data is prepared

## 9. Environment & Configuration

Define environment setup and configuration management.

Must include:

- **Environment variables**: Required variables per environment
- **Local development**: How to set up and run locally
- **Feature flags**: If used, how they are managed

---

# Optional Sections

| Section                        | When to Include                                        |
| ------------------------------ | ------------------------------------------------------ |
| **Database Migration Scripts** | When migrations are part of implementation, not design |
| **API Client Generation**      | When auto-generating API clients from OpenAPI spec     |
| **Seed Data Scripts**          | When implementation requires specific seed data        |
| **Performance Testing Plan**   | When performance is a critical requirement             |

---

# Engineering Objects

| Object    | Fields                                                                                   |
| --------- | ---------------------------------------------------------------------------------------- |
| **Task**  | ID, Title, Description, Type, Dependencies[], Effort, AcceptanceCriteria[], References[] |
| **Phase** | Name, Dependencies[], Tasks[], Duration, AcceptanceCriteria[]                            |

---

# Quality Gate Criteria

| Dimension        | Criteria                                                                          |
| ---------------- | --------------------------------------------------------------------------------- |
| **Completeness** | All implementation tasks are identified and described                             |
| **Traceability** | Every task traces to a spec element (API endpoint, DB table, UI component)        |
| **Feasibility**  | Phases are logically ordered; dependencies are resolved; estimates are reasonable |
| **Testability**  | Each task has clear acceptance criteria that can be verified                      |
| **Coverage**     | Testing strategy covers unit, integration, and critical user flows                |

---

# Downstream Consumers

| Role             | Artifact Produced                 |
| ---------------- | --------------------------------- |
| Development Team | Working Software (implementation) |
| QA Lead          | Test Plan (AES-TEST)              |

---

# Related Documents

- `docs/07-quality-gates.md` — Gate 7 — Implementation Review
- `checklists/implementation-review.md` — Gate 7 checklist
- `templates/Implementation-Plan.md` — Template
- `schemas/aes-plan.schema.json` — Machine-validatable schema
