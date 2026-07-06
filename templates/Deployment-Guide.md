---
asf_artifact:
  name: "[Project Name] — Deployment Guide"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-DEPLOY v1.0.0"
  owner: "DevOps Lead"
  reviewers:
    - "Solution Architect"
    - "Security Lead"
  consumers:
    - "Operations Team"
    - "Development Team"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
  quality_gate: "Gate 9 — Deployment Review"
---

# [Project Name] — Deployment Guide

## 1. Infrastructure Overview

**Cloud Provider**: [AWS / GCP / Azure]

**Compute**: [Kubernetes / ECS / Serverless / VMs]

**Diagram**: [Infrastructure diagram]

---

## 2. CI/CD Pipeline

```mermaid
flowchart LR
  A[Commit] --> B[Build]
  B --> C[Test]
  C --> D[Security Scan]
  D --> E[Build Image]
  E --> F[Deploy Staging]
  F --> G[Integration Tests]
  G --> H[Deploy Production]
```

---

## 3. Environment Configuration

| Environment | Purpose        | Infrastructure | Access      |
| ----------- | -------------- | -------------- | ----------- |
| dev         | Development    | [Spec]         | All devs    |
| staging     | Pre-production | [Spec]         | DevOps      |
| production  | Live           | [Spec]         | DevOps only |

---

## 4. Deployment Process

**Strategy**: Rolling update / Blue-green / Canary

**Health Checks**: `GET /health` — expects 200

**Rollback**: [Automated/manual rollback steps]

---

## 5. Monitoring

**Logging**: [Tool] — [Retention]

**Metrics**: CPU, memory, request latency, error rate

**Alerting**: PagerDuty / Slack for P0/P1

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
