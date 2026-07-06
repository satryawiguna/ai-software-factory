# ADR Tooling Guide

---

## Overview

Architecture Decision Records (ADRs) document significant engineering decisions with context, alternatives, and consequences.

---

## ADR Lifecycle

```
Proposed → Accepted → Deprecated → Superseded
                ↑           ↑
                └───────────┘
              (can be superseded
               while still accepted)
```

| Status         | Meaning                                               |
| -------------- | ----------------------------------------------------- |
| **Proposed**   | Decision is suggested but not yet approved            |
| **Accepted**   | Decision has been approved and is in effect           |
| **Deprecated** | Decision is no longer recommended but still in effect |
| **Superseded** | A newer ADR has replaced this one                     |

---

## ADR Template (Nygard style with enhancements)

```markdown
# ADR-[NUMBER]: [Title]

## Status

Proposed | Accepted | Deprecated | Superseded

## Context

[Forces at play — technical, business, or organizational reasons
requiring a decision. Include relevant background, constraints, and
any existing approaches that influence this decision.]

## Decision

We will [describe the chosen approach in active voice].

## Alternatives Considered

| Alternative | Reason Not Chosen |
| ----------- | ----------------- |
| [Option A]  | [Why rejected]    |
| [Option B]  | [Why rejected]    |

## Consequences

**Positive**:

- [Benefit 1]
- [Benefit 2]

**Negative**:

- [Trade-off 1]
- [Trade-off 2]

**Neutral**:

- [Observation 1]

## Related ADRs

- [ADR-001: Previous Decision]
```

---

## Numbering Convention

ADR files follow sequential numbering:

```
docs/decisions/ADR-001-database-choice.md
docs/decisions/ADR-002-api-framework.md
docs/decisions/ADR-003-auth-strategy.md
```

Numbers are never reused. If ADR-001 is superseded, ADR-004 might supersede it.

---

## Writing Guidelines

1. **Write for a future developer** — they need to understand your rationale
2. **Include the rejected alternatives** — knowing what was considered is as important as knowing what was chosen
3. **Be specific** — "We will use PostgreSQL 16" not "We will use a relational database"
4. **Link related ADRs** — if a decision relates to another ADR, reference it
5. **Keep them short** — 200-500 words is ideal; if longer, split into multiple ADRs
6. **Version control** — ADRs are checked into the repository alongside code

---

## Tools

| Tool                                                                | Description                                                |
| ------------------------------------------------------------------- | ---------------------------------------------------------- |
| [adr-tools](https://github.com/npryce/adr-tools)                    | Command-line tool for creating, listing, and managing ADRs |
| [adr-log](https://github.com/adr/adr-log)                           | Generate a chronological decision log from ADR files       |
| [markdown-link-check](https://github.com/tcort/markdown-link-check) | Verify ADR cross-references are valid                      |

### adr-tools Quick Start

```bash
# Install
brew install adr-tools

# Create a new ADR
adr new Database selection for order service

# Creates: docs/decisions/ADR-001-database-selection-for-order-service.md

# Supersede an existing ADR
adr new -s 1 Switch from PostgreSQL to CockroachDB
```

### Manual ADR Creation

If not using adr-tools:

1. Determine next number from existing files
2. Create file: `docs/decisions/ADR-{NNN}-{kebab-case-title}.md`
3. Use the template above

---

## Where ADRs Fit in AES-ARCH

In the Architecture Document (AES-ARCH), ADRs appear in Section 14 (Architecture Decision Records). Every significant technology choice, integration pattern, or architectural approach should have an associated ADR.

**Examples of decisions that warrant an ADR**:

- Database technology selection
- API protocol choice (REST vs. GraphQL vs. gRPC)
- Authentication strategy
- Deployment model (Kubernetes vs. serverless)
- Integration pattern with external systems
- State management approach

---

## Related Knowledge

- `templates/Architecture-Decision-Record.md` — ADR template
- `standards/models/architecture/aes-arch.md` — AES-ARCH spec
