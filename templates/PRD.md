---
asf_artifact:
  name: "[Project Name] — Product Requirements Document"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-PRD v1.0.0"
  owner: "Product Manager"
  reviewers:
    - "Business Analyst"
    - "Solution Architect"
    - "UX Designer"
  consumers:
    - "Solution Architect"
    - "UX Designer"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Discovery Report"
  related_artifacts: []
  quality_gate: "Gate 2 — PRD Review"
---

# [Project Name] — Product Requirements Document

## 1. Executive Summary

**Problem Statement**: [What problem is being solved?]

**Proposed Solution**: [High-level approach]

**Business Value**: [Why this matters — revenue, retention, efficiency, etc.]

**Target Audience**: [Who benefits?]

**Success Criteria Summary**: [How we know it worked]

---

## 2. Business Objectives

| Goal     | KPI      | Target         | Timeframe      |
| -------- | -------- | -------------- | -------------- |
| [Goal 1] | [Metric] | [Target value] | [Date/Quarter] |
| [Goal 2] | [Metric] | [Target value] | [Date/Quarter] |

---

## 3. Scope

### In-Scope

- [Feature/capability 1]
- [Feature/capability 2]

### Out-of-Scope

- [Explicitly excluded 1]
- [Explicitly excluded 2]

### MVP Boundaries

[What constitutes the MVP vs. future phases]

---

## 4. Stakeholders

| Name/Role     | Interest   | Influence           | Engagement Strategy |
| ------------- | ---------- | ------------------- | ------------------- |
| [Stakeholder] | [Interest] | High / Medium / Low | [Strategy]          |

---

## 5. User Personas

### [Persona Name]

- **Role**: [Title]
- **Goals**: [What they want to accomplish]
- **Pain Points**: [Current frustrations]
- **Proficiency**: Low / Medium / High
- **Usage Pattern**: [Frequency, context]

### [Persona Name 2]

...

---

## 6. User Stories

| ID     | Title   | As a...   | I want to... | So that... | Priority  |
| ------ | ------- | --------- | ------------ | ---------- | --------- |
| US-001 | [Title] | [Persona] | [Capability] | [Value]    | Must Have |

---

## 7. Functional Requirements

| ID     | Title   | Description       | Priority  | Traces To |
| ------ | ------- | ----------------- | --------- | --------- |
| FR-001 | [Title] | [Behavioral spec] | Must Have | US-001    |

### Requirement Quality Assessment (IEEE 29148)

| FR ID  | Necessary | Unambiguous | Complete | Consistent | Feasible | Verifiable | Traceable |
| ------ | --------- | ----------- | -------- | ---------- | -------- | ---------- | --------- |
| FR-001 | ✅        | ✅          | ✅       | ✅         | ✅       | ✅         | ✅        |

---

## 8. Acceptance Criteria

| ID     | User Story | Given          | When     | Then               | Type  |
| ------ | ---------- | -------------- | -------- | ------------------ | ----- |
| AC-001 | US-001     | [Precondition] | [Action] | [Expected outcome] | Happy |

---

## 9. Non-Functional Requirements

| ID      | Category    | Description   | Target Metric | Priority  |
| ------- | ----------- | ------------- | ------------- | --------- |
| NFR-001 | Performance | [Description] | [Target]      | Must Have |

---

## 10. Business Rules

| ID     | Description      | Source   | Trigger           |
| ------ | ---------------- | -------- | ----------------- |
| BR-001 | [Rule statement] | [Origin] | [When it applies] |

---

## 11. Assumptions & Constraints

### Assumptions

| ID    | Description  | Impact If Wrong |
| ----- | ------------ | --------------- |
| A-001 | [Assumption] | [Impact]        |

### Constraints

| ID    | Description  | Rationale       |
| ----- | ------------ | --------------- |
| C-001 | [Constraint] | [Why it exists] |

---

## 12. Risks & Mitigations

| ID    | Description | Impact | Probability | Mitigation | Contingency | Owner    |
| ----- | ----------- | ------ | ----------- | ---------- | ----------- | -------- |
| R-001 | [Risk]      | High   | Medium      | [Action]   | [Backup]    | [Person] |

---

## 13. Data Requirements

**Key Entities**: [Entity 1], [Entity 2]

**Data Retention**: [Policy]

**Data Migration**: [Approach if applicable]

**Integration Data Flows**: [Description if applicable]

---

## 14. Dependencies

| Name         | Type                            | Description   |
| ------------ | ------------------------------- | ------------- |
| [Dependency] | External System / Team / Vendor | [Description] |

---

## 15. Glossary

| Term   | Definition   |
| ------ | ------------ |
| [Term] | [Definition] |

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
