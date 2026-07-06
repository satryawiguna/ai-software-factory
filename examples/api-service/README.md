# Payment API Service — ASF Example

**Tier**: Small Team (3 agents)
**Project Type**: RESTful API microservice

---

## Overview

This example demonstrates the optimized ASF lifecycle (API Service fast-path) applied to a fictional "PaymentAPI" service — a payment processing microservice.

**Fast-path applied**: Skip UI, combine Architecture+DB+API into one design phase, 3-agent team.

---

## Artifacts

| Phase | Artifact                         | Status      |
| ----- | -------------------------------- | ----------- |
| 1+2   | Combined Discovery + PRD         | ✅ Complete |
| 3+4+5 | Combined Architecture + DB + API | ✅ Complete |
| 7     | Implementation Plan              | ✅ Complete |
| 9     | Deployment Guide                 | ✅ Complete |

## Key Decisions

- **Stack**: Go (Chi framework) + PostgreSQL + Redis
- **API**: REST with cursor-based pagination
- **Auth**: API Keys (for merchants) + JWT (for dashboard)
- **Events**: Kafka for payment lifecycle events
- **Deployment**: Docker on Kubernetes (EKS)

## Directory Structure

```
docs/
├── PRD.md
├── design-document.md          (combined Arch + DB + API)
├── implementation-plan.md
├── deployment-guide.md
└── decisions/
    ├── ADR-001-language-framework.md
    └── ADR-002-event-stream.md
api/
└── openapi.yaml
database/
├── migrations/
└── seeders/
backend/
└── (Go service)
deployment/
├── docker/
└── kubernetes/
```
