# Agent Handoff Protocol

Version: 1.0.0

Status: Draft

---

# Overview

This document defines the protocol for passing engineering artifacts between AI agent roles within the AI Software Factory.

Every handoff follows a standardized process to ensure traceability, quality, and clarity.

---

# Handoff Lifecycle

```mermaid
flowchart LR
  A[Producer Agent] -->|"Completes Artifact"| B[Quality Gate]
  B -->|"Approved"| C[Consumer Agent]
  B -->|"Revision Required"| A
  C -->|"Consumes & Produces Next"| D[Next Artifact]
```

---

# Handoff Contract

Every artifact handoff must include the following information:

## Required Fields

| Field             | Description                                    | Example                                   |
| ----------------- | ---------------------------------------------- | ----------------------------------------- |
| **From**          | Producing role                                 | Solution Architect                        |
| **To**            | Consuming role(s)                              | Database Architect, API Architect         |
| **Artifact**      | The artifact being handed off                  | Architecture Document v1.0.0              |
| **Status**        | Current artifact status                        | Approved                                  |
| **Quality Gate**  | Gate that validated this artifact              | Gate 3 — Architecture Review              |
| **Key Decisions** | Critical context the consumer needs            | "We chose PostgreSQL over MongoDB"        |
| **Open Items**    | Items the consumer should be aware of          | "Cache strategy TBD pending load testing" |
| **Deadline**      | When the consumer's artifact is due (optional) | 2026-07-13                                |

---

# Handoff Message Template

```markdown
## Handoff: [Artifact Name]

**From**: [Producer Role]
**To**: [Consumer Role(s)]
**Artifact**: [Name vX.X.X]
**Status**: [Approved / Approved with Recommendations]
**Quality Gate**: [Gate N — Name]

### Key Decisions

- [Decision 1]
- [Decision 2]

### Open Items

- [Item 1]
- [Item 2]

### Context for Consumer

[Additional guidance or warnings for the consuming role]
```

---

# Handoff Rules

1. **Only approved artifacts may be handed off.** Draft or "Revision Required" artifacts must not be consumed downstream.
2. **The producer is responsible for the handoff message.** The consumer should not need to rediscover context.
3. **The consumer acknowledges receipt.** A simple confirmation that the artifact has been received and understood.
4. **Open items are tracked.** If the consumer discovers issues, they are documented as findings in the next quality gate.
5. **Handoffs are asynchronous.** The producer and consumer do not need to interact in real-time.
