---
asf_artifact:
  name: "[Project Name] — Test Plan"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-TEST v1.0.0"
  owner: "QA Lead"
  reviewers:
    - "Solution Architect"
    - "Frontend Lead"
    - "Backend Lead"
  consumers:
    - "QA Team"
    - "Development Team"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "PRD (AES-PRD)"
    - "API Specification (AES-API)"
    - "UI/UX Specification (AES-UI)"
    - "Implementation Plan (AES-PLAN)"
  quality_gate: "Gate 8 — QA Review"
---

# [Project Name] — Test Plan

## 1. Testing Scope

**In-Scope**: [Features/components to test]

**Out-of-Scope**: [Explicitly excluded]

**Risk-Based Prioritization**: [High-risk areas]

---

## 2. Test Levels

| Level       | Scope   | Framework   | Coverage Target |
| ----------- | ------- | ----------- | --------------- |
| Unit        | [Scope] | [Framework] | [Target]        |
| Integration | [Scope] | [Framework] | [Target]        |
| E2E         | [Scope] | [Framework] | [Target]        |

---

## 3. Test Cases

| ID     | Title   | Requirement | Preconditions | Steps   | Expected Result | Priority |
| ------ | ------- | ----------- | ------------- | ------- | --------------- | -------- |
| TC-001 | [Title] | FR-001      | [Precond]     | [Steps] | [Result]        | High     |

---

## 4. Entry & Exit Criteria

**Entry Criteria**: Code complete, environment ready

**Exit Criteria**: All critical tests pass, no P0/P1 defects

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
