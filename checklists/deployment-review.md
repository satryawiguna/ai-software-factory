# Gate 9 — Deployment Review Checklist

**Validates**: Deployment Guide (AES-DEPLOY) + Deployment Readiness

**Owner**: DevOps Lead

---

## Infrastructure

- [ ] Infrastructure is defined (compute, networking, storage)
- [ ] Environment configuration is documented for all environments
- [ ] Access controls are defined per environment

## CI/CD

- [ ] Pipeline stages are defined (build → test → deploy)
- [ ] Approval gates are configured
- [ ] Build artifacts are versioned
- [ ] Rollback strategy is documented

## Deployment

- [ ] Deployment steps are documented and executable
- [ ] Health checks are defined
- [ ] Database migrations are planned (before/after deployment)
- [ ] Rollback procedure is tested

## Security

- [ ] Secrets management is configured
- [ ] Network security (WAF, VPC, firewalls) is in place
- [ ] Compliance requirements are addressed

## Observability

- [ ] Logging is configured and aggregated
- [ ] Key metrics are collected
- [ ] Alerts are configured for P0/P1 conditions
- [ ] Dashboards are created

## Backup & Recovery

- [ ] Database backup schedule is configured
- [ ] Retention policy is defined
- [ ] Recovery procedure is documented

## Decision

- [ ] Approved
- [ ] Approved with Recommendations
- [ ] Revision Required
