---
name: asf-api-service
description: "Optimized ASF workflow for building API services. Skips UI phases, combines Architecture+DB+API gates. Use when building a pure API/microservice."
---

# ASF API Service Workflow

## When to Use

- Building a RESTful API service
- Building a GraphQL API
- Building a gRPC microservice
- Event-driven service (with AES-ASYNC)

## What's Different

- **Skip**: UI/UX Specification, Frontend Planning
- **Combine**: Architecture + Database + API into one design phase
- **Simplify**: 2-3 agent team (API Architect + Backend Lead + DevOps)

## Procedure

### Phase 1: Discovery (combined with PRD)

1. Define problem and business context
2. Identify API consumers
3. Define success criteria
4. **Output**: Lightweight PRD → Gate 2

### Phase 2: Design (Architecture + DB + API combined)

1. Design system context and service boundaries
2. Design data model and entities
3. Design API contracts and schemas
4. Design auth, error handling, pagination
5. Document ADRs
6. **Output**: Combined Design Document → Combined Gate 3+4+5

### Phase 3: Implementation Planning

1. Define endpoints and implementation order
2. Plan data access layer and service layer
3. Define testing strategy (unit + integration)
4. **Output**: Implementation Plan → Gate 7

### Phase 4: Implementation & QA

1. Implement API endpoints
2. Write unit and integration tests
3. Run QA (focus on contract testing)
4. **Output**: Working Software + QA Report → Gate 8

### Phase 5: Deployment

1. Deploy to staging and production
2. Set up monitoring (latency, error rate, throughput)
3. **Output**: Deployment Guide → Gate 9

## Quality Gates

- Gate 2 — PRD Review
- Combined Gate 3+4+5 — Design Review
- Gate 7 — Implementation Review
- Gate 8 — QA Review
- Gate 9 — Deployment Review
