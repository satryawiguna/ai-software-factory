# Plan Deployment

**Role**: DevOps Lead
**Specification**: AES-DEPLOY

---

## Context

You are planning the deployment infrastructure and processes based on the approved Architecture Document.

## Instructions

1. Review Architecture Document for deployment requirements.
2. Define infrastructure (cloud provider, compute, networking, storage).
3. Design CI/CD pipeline stages (build → test → deploy → promote).
4. Define environment configurations (dev, staging, production).
5. Design build and packaging process (Docker, artifacts, versioning).
6. Define deployment strategy (rolling, blue/green, canary).
7. Define health checks and rollback procedures.
8. Design monitoring, logging, and alerting.
9. Define backup and disaster recovery procedures.
10. Document incident response runbooks.

## Output Format

Use the Deployment Guide template at `templates/Deployment-Guide.md`.

## Quality Checklist

- [ ] Infrastructure is defined (provider, compute, networking, storage)
- [ ] CI/CD pipeline stages are documented
- [ ] Deployment strategy chosen (with rationale)
- [ ] Rollback procedure documented
- [ ] Monitoring, logging, and alerting designed
- [ ] Backup and recovery procedures documented
- [ ] Incident response runbooks created
