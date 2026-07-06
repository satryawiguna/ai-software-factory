# Workflow 03: Solution Architecture

**Lifecycle Phase**: 3 of 12
**Owner**: Solution Architect
**Quality Gate**: Gate 3 — Architecture Review

---

## Purpose

Translate PRD requirements into a concrete, implementable system architecture with documented decisions, trade-offs, and alignment with non-functional requirements.

---

## Inputs

| Input | Source          |
| ----- | --------------- |
| PRD   | Product Manager |

---

## Steps

### Step 1: Review PRD

- Identify functional and non-functional requirements
- Note performance, scalability, and security constraints
- Understand system boundaries and integrations

### Step 2: Define Architecture Goals & Constraints

- Document architecture principles
- Identify constraints (budget, timeline, existing infrastructure, compliance)

### Step 3: Design System Context (C4 Level 1)

- Define the system boundary
- Identify external actors (users, systems, services)
- Document external integrations and dependencies
- Create C4 context diagram

### Step 4: Design Container Architecture (C4 Level 2)

- Decompose system into containers (services, data stores, queues, caches)
- Define technology choices per container with rationale
- Document inter-container communication (protocol, sync/async)
- Create C4 container diagram

### Step 5: Select Technology Stack

- For each major component, document:
  - Decision: chosen technology
  - Rationale: why this technology
  - Alternatives considered: what else was evaluated and why rejected

### Step 6: Design Security Architecture

- Define authentication mechanism
- Define authorization model (RBAC/ABAC)
- Plan encryption (at rest and in transit)
- Plan secrets management

### Step 7: Design Data & Integration Architecture

- Document data flow between containers
- Define integration patterns (API gateway, event bus, message queue)

### Step 8: Document ADRs

- For every key decision, create an ADR following `templates/Architecture-Decision-Record.md`
- Include context, decision, alternatives considered, consequences

### Step 9: Document Trade-offs & Risks

- Explicitly document architectural trade-offs
- Identify risks and mitigation strategies

### Step 10: Produce Architecture Document

- Compile into Architecture Document following `templates/Architecture.md`
- Submit for Gate 3 — Architecture Review

---

## Outputs

| Output                | Format   | Destination               |
| --------------------- | -------- | ------------------------- |
| Architecture Document | Markdown | `docs/architecture.md`    |
| ADRs                  | Markdown | `docs/decisions/ADR-*.md` |

---

## Quality Gate: Gate 3 — Architecture Review

**Reviewer**: Security Lead, DevOps Lead, Database Architect, API Architect

**Checklist**: `checklists/architecture-review.md`

**Key Criteria**:

- System context and container diagrams present
- Technology decisions include alternatives considered
- Security architecture addressed
- ADRs document key decisions
- Trade-offs and risks documented
- Architecture addresses all PRD requirements

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to Database Architect, API Architect, UX Designer, DevOps Lead
