# AES-DEPLOY: Deployment Guide Specification

Version: 1.0.0

Status: Draft

---

# Overview

AES-DEPLOY defines the required structure, metadata, engineering objects, quality criteria, and relationships for Deployment Guide artifacts within the AI Software Factory.

Every Deployment Guide produced within ASF must conform to this specification.

---

# Purpose

The Deployment Guide artifact exists to:

- Define how the system is built, packaged, deployed, and operated in production.
- Document infrastructure, CI/CD pipeline, environment configuration, and operational runbooks.
- Ensure that deployments are repeatable, auditable, and reversible.
- Provide the foundation for ongoing operations and incident response.

---

# Ownership

| Role            | Responsibility |
| --------------- | -------------- |
| **DevOps Lead** | Primary owner  |

---

# Required Metadata

```yaml
---
asf_artifact:
  name: "[Project Name] — Deployment Guide"
  version: "1.0.0-draft.1"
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
  related_artifacts:
    - "Implementation Plan (AES-PLAN)"
  quality_gate: "Gate 9 — Deployment Review"
---
```

---

# Required Sections

## 1. Infrastructure Overview

Define the infrastructure that hosts the system.

Must include:

- **Cloud provider**: AWS, GCP, Azure, or on-premise
- **Compute**: Container orchestration (Kubernetes, ECS), serverless (Lambda), VMs
- **Networking**: VPC, subnets, load balancers, DNS, CDN
- **Storage**: Database instances, object storage (S3), file systems
- **Diagram**: Infrastructure diagram showing all components

## 2. CI/CD Pipeline

Define how code moves from commit to production.

Must include:

- **Pipeline stages**: Build → Test → Security Scan → Build Image → Deploy to Staging → Integration Tests → Deploy to Production
- **Trigger**: What triggers each stage (push to branch, PR merge, manual approval)
- **Artifact management**: Where build artifacts are stored (container registry, package registry)
- **Environment promotion**: How code promotes from dev → staging → production
- **Approval gates**: Manual approvals required at each stage

## 3. Environment Configuration

Define each deployment environment.

Each environment must include:

- **Name**: dev, staging, production, etc.
- **Purpose**: What this environment is used for
- **Infrastructure**: Compute, database, cache instances per environment
- **Configuration management**: How env-specific config is managed (env vars, config maps, secrets)
- **Access control**: Who can deploy to this environment

## 4. Build & Package

Define how the application is built and packaged.

Must include:

- **Build process**: Steps to compile, bundle, and optimize the application
- **Containerization**: Dockerfile practices, base images, multi-stage builds
- **Versioning**: How build artifacts are tagged (git SHA, SemVer)
- **Dependency management**: How dependencies are locked and scanned

## 5. Deployment Process

Define the deployment procedure for each environment.

Must include:

- **Deployment strategy**: Rolling update, blue/green, canary
- **Orchestration**: Helm charts, Kubernetes manifests, Terraform/Pulumi, CloudFormation
- **Database migrations**: When migrations run relative to deployment (before, after, or during)
- **Health checks**: Endpoints used to verify deployment success
- **Rollback**: How to revert a failed deployment (automated rollback triggers, manual rollback steps)

## 6. Monitoring & Observability

Define how the system is monitored in production.

Must include:

- **Logging**: Log aggregation tool, structured logging format, retention policy
- **Metrics**: Key metrics collected (USE method for resources, RED method for services)
- **Tracing**: Distributed tracing setup (OpenTelemetry, Jaeger, Datadog)
- **Dashboards**: List of operational dashboards and what they display
- **Alerting**: Critical alerts, thresholds, notification channels (PagerDuty, Slack, email)

## 7. Backup & Recovery

Define data protection procedures.

Must include:

- **Database backups**: Frequency, retention, storage location
- **File storage backups**: S3 versioning, cross-region replication
- **Disaster recovery**: RPO/RTO, failover plan, recovery runbook
- **Testing**: How backup restoration is tested and how often

## 8. Incident Response

Define how production incidents are handled.

Must include:

- **Severity levels**: P0 (critical) through P3 (minor) with response SLAs
- **On-call rotation**: Schedule, escalation path
- **Incident runbook**: Steps for common incident types (high latency, service down, data inconsistency)
- **Post-mortem**: Process for documenting root cause and action items

## 9. Security & Compliance

Define production security measures.

Must include:

- **Secrets management**: How secrets are stored and rotated (Vault, AWS Secrets Manager, etc.)
- **Network security**: WAF, DDoS protection, IP whitelisting, VPN
- **Compliance**: Audit logging, data retention, access reviews
- **Vulnerability management**: Scanning schedule, patching policy

## 10. Release Process

Define the end-to-end release workflow.

Must include:

- **Release cadence**: How often releases occur
- **Release checklist**: Pre-release and post-release verification steps
- **Change management**: How changes are documented and approved
- **Communication**: Stakeholder notification before and after releases

---

# Optional Sections

| Section                       | When to Include                                    |
| ----------------------------- | -------------------------------------------------- |
| **Multi-Region Deployment**   | When deploying to multiple geographic regions      |
| **Cost Optimization**         | When cost monitoring and optimization are required |
| **Compliance Certifications** | When SOC2, HIPAA, PCI-DSS compliance is required   |
| **Chaos Engineering**         | When resilience testing is part of operations      |

---

# Engineering Objects

| Object            | Fields                                                   |
| ----------------- | -------------------------------------------------------- |
| **Environment**   | Name, Purpose, Infrastructure[], Config[], AccessControl |
| **PipelineStage** | Name, Trigger, Steps[], ApprovalRequired, Artifacts[]    |
| **Alert**         | Name, Metric, Threshold, Severity, Channel, Runbook      |
| **RunbookStep**   | Step, Action, ExpectedOutcome, Escalation                |

---

# Quality Gate Criteria

| Dimension         | Criteria                                                           |
| ----------------- | ------------------------------------------------------------------ |
| **Completeness**  | All environments, pipeline stages, and runbooks are defined        |
| **Clarity**       | Deployment and rollback steps are precise and executable           |
| **Reliability**   | Rollback strategy is defined; health checks are specified          |
| **Security**      | Secrets management, network security, and compliance are addressed |
| **Observability** | Monitoring, logging, alerting, and dashboards are defined          |
| **Traceability**  | Infrastructure maps to architecture document                       |

---

# Downstream Consumers

| Role             | Activity                               |
| ---------------- | -------------------------------------- |
| Operations Team  | System operation and incident response |
| Development Team | Self-service deployment                |
| Security Lead    | Security and compliance verification   |

---

# Related Documents

- `docs/07-quality-gates.md` — Gate 9 — Deployment Review
- `checklists/deployment-review.md` — Gate 9 checklist
- `templates/Deployment-Guide.md` — Template
- `schemas/aes-deploy.schema.json` — Machine-validatable schema
