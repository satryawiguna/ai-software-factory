# CI/CD Pipeline Patterns

---

## Pipeline Stages

A standard CI/CD pipeline has these stages:

```mermaid
flowchart LR
  A[Commit] --> B[Lint]
  B --> C[Unit Tests]
  C --> D[Build]
  D --> E[Integration Tests]
  E --> F[Security Scan]
  F --> G[Build Image]
  G --> H[Deploy Staging]
  H --> I[Smoke Tests]
  I --> J[Deploy Production]
```

---

## Stage Details

### 1. Lint

- ESLint, Prettier, Biome
- Should complete in < 30 seconds
- Fail fast — no point continuing if style is broken

### 2. Unit Tests

- Run unit tests with coverage
- Should complete in < 2 minutes
- Coverage threshold: 80%+
- Fail if coverage drops below threshold

### 3. Build

- Compile TypeScript, bundle frontend, build Docker image
- Cache dependencies between runs
- Fail if build errors

### 4. Integration Tests

- Requires test database (ephemeral, spun up per run)
- Test API endpoints against real database
- Use Docker Compose or Testcontainers for dependencies

### 5. Security Scan

- Dependency vulnerability scan (Snyk, Dependabot, npm audit)
- SAST (static analysis) for custom code
- Container image scan (Trivy, Grype)

### 6. Build Image

- Build production Docker image
- Tag with git SHA and SemVer
- Push to container registry

### 7. Deploy Staging

- Deploy to staging environment
- Run smoke tests to verify deployment
- Run integration tests against staging

### 8. Deploy Production

- Approval gate (manual for critical deploys)
- Deploy with rollout strategy (rolling, blue/green, canary)
- Monitor error rates and latency during rollout

---

## Deployment Strategies

| Strategy   | Downtime              | Rollback      | Complexity | Best For                        |
| ---------- | --------------------- | ------------- | ---------- | ------------------------------- |
| Rolling    | None                  | Moderate      | Low        | Stateless services              |
| Blue/Green | None (instant switch) | Instant       | Medium     | Critical services               |
| Canary     | None                  | Instant       | High       | Gradual rollout, risk reduction |
| Recreate   | Full downtime         | Full rollback | Lowest     | Batch jobs, non-critical        |

### Blue/Green Deployment

```
Before: Live → Blue (v1.0)
After:  Live → Green (v2.0), Blue → standby
Rollback: Switch back to Blue
```

### Canary Deployment

```
Step 1: 5% traffic to v2.0, 95% to v1.0  → monitor 5 min
Step 2: 25% traffic to v2.0, 75% to v1.0 → monitor 10 min
Step 3: 50% traffic to v2.0, 50% to v1.0 → monitor 15 min
Step 4: 100% traffic to v2.0
Rollback: Point 100% back to v1.0
```

---

## CI/CD Tooling

| Tool           | Best For                                  |
| -------------- | ----------------------------------------- |
| GitHub Actions | GitHub repos, simple to complex pipelines |
| GitLab CI      | GitLab repos, built-in registry           |
| CircleCI       | Fast, Docker-first pipelines              |
| Jenkins        | Enterprise, on-premise, complex workflows |
| ArgoCD         | GitOps for Kubernetes deployments         |

---

## Environment Strategy

| Environment | Purpose                   | Deploy Trigger  | Data                      |
| ----------- | ------------------------- | --------------- | ------------------------- |
| Development | Local dev, feature work   | Manual          | Anonymized / synthetic    |
| CI/Test     | Per-PR testing            | PR creation     | Ephemeral (fresh per run) |
| Staging     | Pre-production validation | Merge to main   | Anonymized production     |
| Production  | Live system               | Manual approval | Real production data      |

---

## Related Knowledge

- `standards/models/operations/aes-deploy.md` — AES-DEPLOY spec
- `knowledge/implementation/testing-strategies.md`
- `knowledge/implementation/observability.md`
