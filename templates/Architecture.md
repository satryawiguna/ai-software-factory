---
asf_artifact:
  name: "[Project Name] — Architecture Document"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-ARCH v1.0.0"
  owner: "Solution Architect"
  reviewers:
    - "Security Lead"
    - "DevOps Lead"
    - "Database Architect"
    - "API Architect"
  consumers:
    - "Database Architect"
    - "API Architect"
    - "Frontend Lead"
    - "Backend Lead"
    - "DevOps Lead"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "PRD (AES-PRD)"
  related_artifacts:
    - "Database Design (AES-DB)"
    - "API Specification (AES-API)"
  quality_gate: "Gate 3 — Architecture Review"
---

# [Project Name] — Architecture Document

## 1. Architecture Goals & Constraints

**Primary Goals**: [Scalability, maintainability, cost-efficiency, etc.]

**Constraints**: [Budget, timeline, existing infra, compliance]

**Architecture Principles**:

- [Principle 1]
- [Principle 2]

---

## 2. System Context (C4 Level 1)

```mermaid
C4Context
  title System Context Diagram
  Person(user, "User", "System user")
  System(system, "Our System", "Description")
  System_Ext(external, "External Service", "Third-party API")
  Rel(user, system, "Uses")
  Rel(system, external, "Integrates with")
```

| Element          | Description                |
| ---------------- | -------------------------- |
| Users            | [Who uses the system]      |
| Our System       | [What the system does]     |
| External Systems | [Third-party integrations] |

---

## 3. Container Architecture (C4 Level 2)

```mermaid
C4Container
  title Container Diagram
  Container(web, "Web App", "Next.js", "Frontend")
  Container(api, "API", "Node.js", "Backend API")
  ContainerDb(db, "Database", "PostgreSQL", "Primary data store")
  Rel(web, api, "HTTP/REST")
  Rel(api, db, "SQL")
```

| Container | Type   | Technology | Responsibilities   |
| --------- | ------ | ---------- | ------------------ |
| [Name]    | [Type] | [Tech]     | [Responsibilities] |

---

## 4. Technology Stack

| Component | Decision | Rationale | Alternatives Considered |
| --------- | -------- | --------- | ----------------------- |
| Frontend  | [Choice] | [Why]     | [Other options]         |
| Backend   | [Choice] | [Why]     | [Other options]         |
| Database  | [Choice] | [Why]     | [Other options]         |

---

## 5. Data Architecture

[Data flow description and diagram]

---

## 6. Security Architecture

**Authentication**: [Auth mechanism]

**Authorization**: [RBAC/ABAC model]

**Encryption**: [At rest and in transit]

**Secrets Management**: [Vault, env vars, etc.]

---

## 7. Deployment Architecture

**Environments**: dev, staging, production

**Infrastructure**: [Compute, networking, storage]

**CI/CD**: [Pipeline stages]

---

## 8. Architecture Decision Records

### ADR-001: [Title]

- **Status**: Proposed | Accepted | Deprecated | Superseded
- **Context**: [Why this decision is needed]
- **Decision**: We will [chosen approach]
- **Alternatives Considered**: [Options explored]
- **Consequences**: [Positive, negative, neutral]

---

## 9. Trade-offs & Risks

| Issue       | Impact   | Mitigation   |
| ----------- | -------- | ------------ |
| [Trade-off] | [Impact] | [Mitigation] |

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
