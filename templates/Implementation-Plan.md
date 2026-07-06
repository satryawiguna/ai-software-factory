---
asf_artifact:
  name: "[Project Name] — Implementation Plan"
  version: "0.1.0-draft.1"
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
  quality_gate: "Gate 7 — Implementation Review"
---

# [Project Name] — Implementation Plan

## 1. Implementation Overview

**Scope**: Frontend + Backend

**Stack**: [Languages, frameworks, tools]

**Prerequisites**: [Setup requirements]

**Estimated Effort**: [Story points / hours / sprints]

---

## 2. Folder Structure

```
project/
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   └── lib/
│   └── package.json
├── backend/
│   ├── src/
│   │   ├── routes/
│   │   ├── services/
│   │   └── models/
│   └── package.json
└── README.md
```

---

## 3. Implementation Phases

### Phase 1: [Name]

- **Dependencies**: [None / specific tasks]
- **Tasks**: [Task list]
- **Estimated Duration**: [Time]
- **Acceptance Criteria**: [Done definition]

---

## 4. Task Breakdown

| ID     | Title  | Type     | Dependencies | Effort | Acceptance Criteria |
| ------ | ------ | -------- | ------------ | ------ | ------------------- |
| FE-001 | [Task] | Frontend | None         | 4h     | [Criteria]          |
| BE-001 | [Task] | Backend  | None         | 6h     | [Criteria]          |

---

## 5. Testing Strategy

**Unit Tests**: Jest/Vitest, 80% coverage target

**Integration Tests**: Supertest, key API flows

**E2E Tests**: Playwright, critical user flows

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
