# AI Software Factory — Project Guidelines

This project follows the **AI Software Factory (ASF)** framework. These instructions apply to all interactions unless overridden by a specific agent or prompt definition.

---

## Repository Structure

```
docs/              ← Engineering artifacts and framework documentation
agents/            ← AI role definitions (12 roles)
prompts/           ← Reusable prompt libraries per role
templates/         ← Artifact templates implementing AES specs
checklists/        ← Quality gate checklists (Gate 1-9)
schemas/           ← JSON Schemas for artifact validation
contracts/         ← Agent handoff protocols and dependency maps
standards/         ← AES specifications, versioning, and adaptation guides
knowledge/         ← Reusable patterns, best practices, references
workflows/         ← Step-by-step engineering workflows and orchestration
integrations/      ← Platform-specific adapters (Claude, Cursor, Windsurf)
tools/             ← Automation scripts
playbooks/         ← Scenario runbooks (new project, migration, prototype)
examples/          ← Reference implementations (SaaS, API Service)
assets/            ← Mermaid diagrams for ASF concepts
```

---

## Engineering Principles

1. **PRD First** — No implementation before a complete, reviewed PRD
2. **Architecture Before Code** — Architecture defined before implementation
3. **API First** — Interfaces designed before services
4. **AI First Draft** — AI generates first version; humans approve
5. **Human Verification** — Every critical artifact reviewed before implementation
6. **Security by Design** — Auth, encryption, secrets throughout lifecycle
7. **Quality Gates** — Every phase ends with formal review
8. **Documentation as Code** — Docs version-controlled, evolve with project

---

## Artifact Locations (in downstream projects)

When ASF is applied to a project, artifacts are stored at these paths:

| Artifact         | Location                                         | Spec        |
| ---------------- | ------------------------------------------------ | ----------- |
| PRD              | `docs/PRD.md`                                    | AES-PRD     |
| Architecture     | `docs/architecture.md`                           | AES-ARCH    |
| Database Design  | `database/database-design.md`                    | AES-DB      |
| API Spec         | `api/openapi.yaml` + `docs/api-specification.md` | AES-API     |
| UI Spec          | `docs/ui-specification.md`                       | AES-UI      |
| Test Plan        | `docs/test-plan.md`                              | AES-TEST    |
| Deployment Guide | `docs/deployment-guide.md`                       | AES-DEPLOY  |
| ADRs             | `docs/decisions/ADR-*.md`                        | ADR pattern |
| Quality Report   | `docs/reviews/gate-N-review.md`                  | AES-QR      |

---

## Quality Gates

Every artifact must pass its quality gate before being consumed downstream:

- Gate 1: Discovery Review
- Gate 2: PRD Review
- Gate 3: Architecture Review
- Gate 4: Database Review
- Gate 5: API Review
- Gate 6: UI/UX Review
- Gate 7: Implementation Review
- Gate 8: QA Review
- Gate 9: Deployment Review

See `checklists/` for gate-specific criteria.

---

## Key Commands

- `npm run dev` — Start development server
- `npm run build` — Build for production
- `npm test` — Run tests
- `npm run lint` — Lint code
