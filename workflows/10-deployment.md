# Workflow 10: Deployment

**Lifecycle Phase**: 10 of 12
**Owner**: DevOps Lead
**Quality Gate**: Gate 9 — Deployment Review

---

## Purpose

Release the verified software to production safely, reliably, and with full observability, ensuring rollback capability and operational readiness.

---

## Inputs

| Input                 | Source             |
| --------------------- | ------------------ |
| Architecture Document | Solution Architect |
| Working Software      | Development Team   |
| QA Report             | QA Lead            |

---

## Steps

### Step 1: Review Architecture & QA Report

- Understand deployment requirements from architecture
- Review QA report for any production concerns
- Confirm release readiness

### Step 2: Prepare Infrastructure

- Provision or verify production infrastructure
- Configure networking (VPC, load balancers, DNS, CDN)
- Set up monitoring and logging
- Configure secrets management

### Step 3: Configure CI/CD Pipeline

- Build pipeline: compile, test, security scan, package
- Deploy pipeline: staging deploy, integration tests, production deploy
- Configure approval gates for production promotion
- Set up artifact registry

### Step 4: Deploy to Staging

- Deploy build artifacts to staging environment
- Run integration tests against staging
- Verify health checks pass
- Perform smoke tests

### Step 5: Deploy to Production

- Execute deployment strategy (rolling, blue/green, canary)
- Apply database migrations (before/after deployment)
- Monitor deployment metrics
- Verify health checks pass

### Step 6: Verify Production

- Monitor error rates, latency, and throughput
- Verify critical user flows in production
- Confirm telemetry data is flowing

### Step 7: Document Rollback Procedure

- Ensure rollback steps are documented and tested
- Define rollback triggers (error rate spike, latency degradation)

### Step 8: Produce Deployment Guide

- Compile into Deployment Guide following `templates/Deployment-Guide.md`
- Submit for Gate 9 — Deployment Review

---

## Outputs

| Output             | Format          | Destination                |
| ------------------ | --------------- | -------------------------- |
| Deployment Guide   | Markdown        | `docs/deployment-guide.md` |
| Production Release | Running service | Production environment     |

---

## Quality Gate: Gate 9 — Deployment Review

**Reviewer**: Solution Architect, Security Lead

**Checklist**: `checklists/deployment-review.md`

**Key Criteria**:

- Infrastructure defined (compute, networking, storage)
- CI/CD pipeline configured
- Rollback strategy documented
- Monitoring, logging, and alerting configured
- Secrets management in place
- Backup and recovery procedures documented

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: System is live in production
