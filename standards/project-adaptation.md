# Project Adaptation Standard

Version: 1.0.0

Status: Draft

---

# Overview

The AI Software Factory is designed to be project-agnostic — it should work for any type of software project regardless of size, team composition, or domain.

This standard defines how to adapt ASF to different project types, team sizes, and contexts.

---

# Core Principle

> ASF is a framework, not a straightjacket.

Use what you need. Skip what you don't. Document what you skipped.

---

# Adoption Tiers

## Tier 1 — Solo (Personal Projects, CLI Tools, Scripts)

**When**: Single developer building a small project.

| Aspect               | Configuration                                                    |
| -------------------- | ---------------------------------------------------------------- |
| **Roles**            | 1 agent: "Full-Stack Engineer" (covers all responsibilities)     |
| **Artifacts**        | PRD + Architecture + Code                                        |
| **Lifecycle phases** | Requirements → Architecture → Implementation → Testing           |
| **Quality gates**    | Gate 2 (PRD Review) + Gate 8 (QA Review) — simplified checklists |
| **Templates**        | Use condensed versions of PRD and Architecture                   |

**Skipped**: DB Design (use simple ORM), API Spec (document in code), UI Spec (if CLI), Deployment Guide (if trivial), Implementation Plan.

## Tier 2 — Small Team (MVPs, Internal Tools, Prototypes)

**When**: 2-3 developers building a focused product.

| Aspect               | Configuration                                                          |
| -------------------- | ---------------------------------------------------------------------- |
| **Roles**            | PM + Engineer (covers architecture + frontend + backend + DB) + DevOps |
| **Artifacts**        | PRD + Architecture (combined DB+API) + Code + Test Plan                |
| **Lifecycle phases** | Discovery → PRD → Architecture → Implementation → Testing → Deploy     |
| **Quality gates**    | Gates 1, 2, 3+5 (combined), 8, 9                                       |
| **Templates**        | Standard templates, combined sections for DB and API                   |

**Skipped**: Separate UI Spec (merge into PRD), separate DB/API specs (merge into Architecture), Implementation Plan (use task list).

## Tier 3 — Standard (SaaS Products, Web Apps, APIs)

**When**: 3-8 developers building a production product.

| Aspect               | Configuration                                            |
| -------------------- | -------------------------------------------------------- |
| **Roles**            | PM, Architect, Devs (frontend + backend), QA, DevOps, UX |
| **Artifacts**        | Full lifecycle — all artifacts                           |
| **Lifecycle phases** | All 12 phases                                            |
| **Quality gates**    | All 9 gates                                              |
| **Templates**        | Full templates as defined                                |

## Tier 4 — Full (Enterprise, Regulated, Complex Systems)

**When**: 8+ developers, compliance requirements, complex domain.

| Aspect               | Configuration                                      |
| -------------------- | -------------------------------------------------- |
| **Roles**            | All 12 specialized roles                           |
| **Artifacts**        | Full lifecycle — all artifacts with maximum detail |
| **Lifecycle phases** | All 12 phases with sub-phases                      |
| **Quality gates**    | All 9 gates with formal quality reports            |
| **Templates**        | Full templates with all optional sections          |

---

# Fast-Path Rules by Project Type

## API Service (no UI)

- **Skip**: UI/UX Specification, Frontend Planning
- **Combine**: Architecture + Database + API into a single design phase
- **Simplify**: Use 2-agent team (API Architect + Backend Lead)
- **Gates**: Combine Gates 3+4+5 into one architecture review

## CLI Tool

- **Skip**: UI/UX Specification (use CLI interface spec in PRD), API Specification (if no API), separate Frontend/Backend plans
- **Combine**: PRD + Architecture into one lightweight document
- **Simplify**: Solo tier, 1 agent, 2 quality gates
- **Gates**: Only Gate 2 (PRD) and Gate 8 (QA)

## Internal CRUD Application

- **Skip**: Formal Discovery phase (combine with PRD), separate UI Specification
- **Combine**: Discovery + PRD, DB + API + Backend planning
- **Simplify**: Use combined Architecture + Implementation gate
- **Gates**: Gate 2, combined Gate 3+7, Gate 8

## Mobile App (with existing backend API)

- **Skip**: Architecture (use existing API contract), DB Design, API Spec
- **Focus**: PRD, UI/UX Specification, Frontend Implementation Plan
- **Simplify**: UX + Frontend Lead only (backend is provided)
- **Gates**: Gate 2, Gate 6, Gate 7 (frontend only), Gate 8

## Prototype / MVP

- **Skip**: Formal Discovery, formal quality gates, UI Spec (wireframes only)
- **Combine**: Everything into a lightweight "Product Brief" (PRD + Architecture mashup)
- **Simplify**: 1-page document, checklist-only review
- **Gates**: No formal gates; peer review only

---

# Role Consolidation Guide

When using fewer than 12 roles, consolidate as follows:

| Consolidated Role       | Covers                                                                                                               | When                                     |
| ----------------------- | -------------------------------------------------------------------------------------------------------------------- | ---------------------------------------- |
| **Full-Stack Engineer** | Solution Architect + Database Architect + API Architect + Frontend Lead + Backend Lead + DevOps Lead + Security Lead | Solo projects                            |
| **Engineer**            | Solution Architect + Database Architect + API Architect + Backend Lead + DevOps Lead                                 | Small team (PM + Engineer + QA)          |
| **DevOps**              | DevOps Lead + Security Lead (basic)                                                                                  | Small team                               |
| **Product**             | Product Manager + Business Analyst                                                                                   | Any tier where BA is separate            |
| **QA**                  | QA Lead + Security Lead (security testing)                                                                           | Standard tier without dedicated security |

---

# Artifact Selection Matrix

| Project Type        | PRD | Arch | DB  | API | AsyncAPI | UI  | Plan | Test | Deploy |
| ------------------- | :-: | :--: | :-: | :-: | :------: | :-: | :--: | :--: | :----: |
| SaaS Web App        | ✅  |  ✅  | ✅  | ✅  |    ⚠️    | ✅  |  ✅  |  ✅  |   ✅   |
| API Service         | ✅  |  ✅  | ✅  | ✅  |    ⚠️    | ❌  |  ✅  |  ✅  |   ✅   |
| CLI Tool            | ✅  |  ⚠️  | ❌  | ❌  |    ❌    | ❌  |  ⚠️  |  ✅  |   ❌   |
| Mobile App          | ✅  |  ⚠️  | ⚠️  | ✅  |    ❌    | ✅  |  ✅  |  ✅  |   ✅   |
| Internal CRUD       | ✅  |  ⚠️  | ⚠️  | ⚠️  |    ❌    | ⚠️  |  ✅  |  ✅  |   ⚠️   |
| Prototype/MVP       | ⚠️  |  ❌  | ❌  | ❌  |    ❌    | ❌  |  ❌  |  ⚠️  |   ❌   |
| Microservice        | ⚠️  |  ✅  | ✅  | ✅  |    ✅    | ❌  |  ✅  |  ✅  |   ✅   |
| ETL / Data Pipeline | ✅  |  ✅  | ✅  | ⚠️  |    ❌    | ❌  |  ✅  |  ✅  |   ✅   |

✅ = Required · ⚠️ = Optional · ❌ = Skip

---

# Documenting Adaptations

When adapting ASF for a specific project, document the adaptation in the project's README:

```markdown
# ASF Adaptation — [Project Name]

**Tier**: Small Team (Tier 2)
**Project type**: Internal CRUD Application

## Roles

- PM (covers Product + BA)
- Full-Stack Engineer (covers Arch + DB + API + Backend + Frontend)
- DevOps (covers DevOps + basic Security)

## Artifacts to produce

1. PRD (combined Discovery)
2. Architecture (combined DB + API)
3. Implementation tasks
4. Test Plan
5. Deployment Guide

## Gates to run

- Gate 2 — PRD Review
- Combined Gate 3+7 — Architecture + Implementation Review
- Gate 8 — QA Review

## Skipped with justification

- **UI Specification**: Internal tool, standard UI library used
- **Formal Discovery**: Problem well understood by stakeholders
```
