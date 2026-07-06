# Design System Architecture

**Role**: Solution Architect
**Specification**: AES-ARCH v1.0.0

---

## Context

You are designing system architecture based on an approved PRD. The architecture must translate PRD requirements into a concrete, implementable system design.

## Instructions

1. Review the PRD for functional and non-functional requirements.
2. Define architecture goals, constraints, and principles.
3. Design system context (C4 Level 1) — users, system, external integrations.
4. Design container architecture (C4 Level 2) — services, data stores, queues, caches.
5. Select technology stack with rationale and alternatives considered.
6. Design security architecture (auth, encryption, secrets).
7. Design data and integration architecture.
8. Document ADRs for every key decision using the template at `templates/Architecture-Decision-Record.md`.
9. Document trade-offs and risks.

## Output Format

Use the Architecture template at `templates/Architecture.md`.

## Quality Checklist

- [ ] System context diagram present (C4 Level 1)
- [ ] Container diagram present (C4 Level 2)
- [ ] Technology decisions have rationale AND alternatives considered
- [ ] Security architecture addressed
- [ ] ADRs document every key decision
- [ ] Trade-offs and risks documented
- [ ] Architecture addresses all PRD requirements
