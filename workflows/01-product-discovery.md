# Workflow 01: Product Discovery

**Lifecycle Phase**: 1 of 12
**Owner**: Business Analyst
**Quality Gate**: Gate 1 — Discovery Review

---

## Purpose

Understand the problem domain, identify stakeholders, document business objectives, and validate that the project is worth pursuing before any requirements are written.

---

## Inputs

| Input                  | Source            |
| ---------------------- | ----------------- |
| Project brief / idea   | Project Sponsor   |
| Market research data   | External research |
| Stakeholder interviews | Business Analyst  |

---

## Steps

### Step 1: Receive Project Brief

- Receive and review the initial project idea or feature request
- Clarify scope with the Project Sponsor
- Identify key questions to answer during discovery

### Step 2: Identify Stakeholders

- List all groups affected by the project
- Determine each stakeholder's interest and influence
- Plan engagement strategy per stakeholder

### Step 3: Conduct Research

- Perform stakeholder interviews
- Analyze business processes and pain points
- Conduct market/competitive analysis (if applicable)
- Identify business rules that govern the domain

### Step 4: Define Business Objectives

- Document measurable business goals
- Define KPIs and success criteria
- Establish timeframes for measurement

### Step 5: Document Constraints & Assumptions

- List known constraints (budget, timeline, technology, compliance)
- Document assumptions with impact analysis
- Identify risks to project success

### Step 6: Produce Discovery Report

- Compile findings into Discovery Report
- Include problem statement, stakeholders, objectives, assumptions, constraints, risks
- Recommend next steps (proceed, pivot, or halt)

---

## Outputs

| Output           | Format         | Destination                |
| ---------------- | -------------- | -------------------------- |
| Discovery Report | Markdown       | `docs/discovery-report.md` |
| Gate 1 Decision  | Quality Report | Project Sponsor            |

---

## Quality Gate: Gate 1 — Discovery Review

**Reviewer**: Product Manager

**Checklist**: `checklists/discovery-review.md`

**Criteria**:

- Problem statement is clearly defined
- Business objectives are documented
- All relevant stakeholders are identified
- Key assumptions are listed with impact analysis
- Constraints are documented with rationale

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to Product Manager for PRD creation
