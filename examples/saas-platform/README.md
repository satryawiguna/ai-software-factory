# SaaS Platform — ASF Example

**Tier**: Standard (6-8 agents)
**Project Type**: Multi-tenant SaaS web application

---

## Overview

This example demonstrates the complete ASF lifecycle applied to a fictional SaaS platform called "TaskFlow" — a project management tool for small teams.

---

## Artifacts

| Phase | Artifact                      | Status      |
| ----- | ----------------------------- | ----------- |
| 1     | Discovery Report              | ✅ Complete |
| 2     | Product Requirements Document | ✅ Complete |
| 3     | Architecture Document         | ✅ Complete |
| 4     | Database Design               | ✅ Complete |
| 5     | API Specification             | ✅ Complete |
| 6     | UI/UX Specification           | ✅ Complete |
| 7     | Implementation Plan           | ✅ Complete |

## Key Decisions

- **Stack**: Next.js 14 (Frontend) + Node.js/Hono (Backend) + PostgreSQL (Database)
- **Auth**: OAuth 2.0 with magic link + Google SSO
- **Deployment**: Docker on AWS ECS (Fargate)
- **Multi-tenancy**: Shared database with Row-Level Security (RLS)

## Directory Structure

```
docs/
├── PRD.md
├── architecture.md
├── database-design.md
├── api-specification.md
├── ui-specification.md
├── implementation-plan.md
└── decisions/
    ├── ADR-001-frontend-framework.md
    ├── ADR-002-database-choice.md
    └── ADR-003-auth-strategy.md
api/
└── openapi.yaml
database/
├── migrations/
└── seeders/
frontend/
└── (Next.js app)
backend/
└── (Hono API)
tests/
├── unit/
├── integration/
└── e2e/
deployment/
├── docker/
└── kubernetes/
```
