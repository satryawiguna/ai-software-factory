# Role Consolidation Guide

Version: 1.0.0

Status: Draft

---

# Overview

Not every project needs 12 specialized AI agents. This guide defines how to consolidate roles into fewer agents based on team size, project complexity, and context.

The principle: **Use the simplest role structure that achieves your quality goals.**

---

# Consolidation Tiers

## Tier 1 — Solo (1 agent)

**For**: Personal projects, CLI tools, scripts, prototypes.

**Consolidated Agent**: Full-Stack Engineer

| Covers      | Original Roles                                                                     |
| ----------- | ---------------------------------------------------------------------------------- |
| Product     | Product Manager, Business Analyst                                                  |
| Engineering | Solution Architect, Database Architect, API Architect, Frontend Lead, Backend Lead |
| Quality     | QA Lead, Security Lead                                                             |
| Operations  | DevOps Lead, Technical Writer                                                      |

**Artifacts to produce**: PRD (condensed) + Architecture (lightweight) + Working Code

**Gates to run**: Gate 2 (PRD) + simplified Gate 8 (QA)

---

## Tier 2 — Small Team (3 agents)

**For**: MVPs, internal tools, startup prototypes.

| Agent               | Covers                                                                                 |
| ------------------- | -------------------------------------------------------------------------------------- |
| **Product Manager** | PM + BA                                                                                |
| **Engineer**        | Solution Architect + Database Architect + API Architect + Frontend Lead + Backend Lead |
| **DevOps**          | DevOps + QA + Security + Technical Writer                                              |

**Artifacts**: PRD + Architecture (combined DB+API) + Code + Deploy Guide

**Gates**: Gate 2, combined Gate 3+5, Gate 8 (simplified), Gate 9

---

## Tier 3 — Standard (6-8 agents)

**For**: SaaS products, web apps, production APIs.

| Agent              | Covers                            |
| ------------------ | --------------------------------- |
| Product Manager    | PM only                           |
| Solution Architect | Architecture + Security oversight |
| Database Architect | DB only                           |
| API Architect      | API only                          |
| Frontend Lead      | Frontend + UX oversight           |
| Backend Lead       | Backend only                      |
| QA Lead            | QA + Security testing             |
| DevOps Lead        | DevOps + Technical Writer         |

**Artifacts**: Full lifecycle — all artifacts

**Gates**: All 9 gates

---

## Tier 4 — Full (12 agents)

**For**: Enterprise, regulated, complex systems.

All 12 specialized roles as defined in `agents/`.

---

# Consolidation Decision Matrix

| Project Characteristic                | Recommended Tier |
| ------------------------------------- | ---------------- |
| Single developer, simple scope        | Solo             |
| 2-3 devs, known domain, fast delivery | Small Team       |
| 3-8 devs, production product          | Standard         |
| 8+ devs, compliance, complex domain   | Full             |
| Prototype / validation                | Solo (fast-path) |
| Internal business tool                | Small Team       |
| External-facing SaaS                  | Standard         |
| Regulated industry (fintech, health)  | Full             |

---

# How to Consolidate

When assigning a consolidated agent, include ALL responsibilities from the covered roles in the agent's prompt:

```
You are acting as: Full-Stack Engineer

You cover these ASF roles:
1. Solution Architect — design architecture, document ADRs
2. Database Architect — design data models, index strategy
3. API Architect — define API contracts
4. Frontend Lead — plan frontend implementation
5. Backend Lead — plan backend implementation
6. QA Lead — define test strategy
7. DevOps Lead — plan deployment
```

This ensures the agent doesn't "drop" responsibilities that would normally be handled by separate roles.
