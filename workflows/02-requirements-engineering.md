# Workflow 02: Requirements Engineering

**Lifecycle Phase**: 2 of 12
**Owner**: Product Manager
**Quality Gate**: Gate 2 — PRD Review

---

## Purpose

Transform discovery findings into a structured, validated Product Requirements Document (PRD) that clearly defines what the system must do, for whom, and why.

---

## Inputs

| Input                | Source           |
| -------------------- | ---------------- |
| Discovery Report     | Business Analyst |
| Stakeholder feedback | Project Sponsor  |

---

## Steps

### Step 1: Review Discovery Report

- Understand problem statement and business objectives
- Review stakeholder analysis and business rules
- Note assumptions, constraints, and risks

### Step 2: Define User Personas

- Create primary and secondary personas
- Document goals, pain points, and usage patterns
- Ensure personas are based on research, not stereotypes

### Step 3: Write User Stories

- Format: "As a [persona], I want to [capability], so that [benefit]"
- Assign MoSCoW priority: Must Have / Should Have / Could Have / Won't Have
- Cover happy path and key error scenarios

### Step 4: Define Functional Requirements

- Derive FRs from user stories (FR-001, FR-002, ...)
- Apply IEEE 29148 quality criteria to each FR:
  - Necessary, Unambiguous, Complete, Consistent, Feasible, Verifiable, Traceable
- Document traceability: FR → User Story → Persona

### Step 5: Write Acceptance Criteria

- Format: Given [precondition] / When [action] / Then [outcome]
- Cover happy path, error path, and edge cases per story

### Step 6: Define Non-Functional Requirements

- Performance, scalability, security, availability, usability, compliance
- Each with target metric and priority

### Step 7: Document Business Rules & Risks

- Define business rules with trigger conditions
- Document risks with mitigations
- Complete risk register

### Step 8: Produce PRD

- Compile all sections into PRD following `templates/PRD.md`
- Include glossary of domain terms
- Submit for Gate 2 — PRD Review

---

## Outputs

| Output         | Format   | Destination                  |
| -------------- | -------- | ---------------------------- |
| PRD            | Markdown | `docs/PRD.md`                |
| Quality Report | Markdown | `docs/reviews/prd-review.md` |

---

## Quality Gate: Gate 2 — PRD Review

**Reviewer**: Solution Architect, UX Designer

**Checklist**: `checklists/prd-review.md`

**Key Criteria**:

- All required sections populated
- Every FR satisfies all 7 IEEE 29148 quality criteria
- Acceptance criteria are testable (Given/When/Then)
- Traceability: FR → User Story → Persona
- Risks identified with mitigations

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to Solution Architect and UX Designer
