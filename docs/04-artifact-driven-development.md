# Artifact-Driven Development (ADD)

Version: 0.1.0

Status: Draft

---

# Overview

Artifact-Driven Development (ADD) is the core engineering methodology of AI Software Factory (ASF).

Instead of asking AI to directly generate code, ASF organizes software development around structured engineering artifacts.

Each artifact represents a deliverable produced during the software development lifecycle.

Every artifact has:

- A clear owner
- Defined inputs
- Defined outputs
- Reviewers
- Quality criteria
- Consumers
- Version history

Artifacts become the single source of truth throughout the project.

---

# Why Artifact-Driven Development?

Traditional AI-assisted development often follows this pattern:

```
Idea
    ↓
Prompt
    ↓
AI
    ↓
Code
```

This approach frequently leads to:

- Missing requirements
- Weak architecture
- Inconsistent documentation
- Difficult maintenance
- Poor traceability
- Large implementation errors

ASF replaces this approach with:

```
Idea
    ↓
Discovery
    ↓
PRD
    ↓
Architecture
    ↓
Database
    ↓
API
    ↓
UI Specification
    ↓
Implementation Plan
    ↓
Code
```

Each step produces an artifact that is reviewed before the next phase begins.

---

# Definition of an Artifact

An artifact is any engineering deliverable that contributes to the software development lifecycle.

Examples include:

- Discovery Report
- Product Requirements Document (PRD)
- Architecture Document
- Database Design
- API Specification
- UI Specification
- Sprint Plan
- Test Plan
- QA Report
- Deployment Guide

Artifacts are permanent project assets.

They are version-controlled and should evolve alongside the software.

---

# Artifact Lifecycle

Every artifact follows the same lifecycle.

```
Draft
    ↓
Review
    ↓
Revision
    ↓
Approval
    ↓
Baseline
    ↓
Consumption
    ↓
Revision (if required)
    ↓
Archive
```

No artifact should skip review.

---

# Artifact Metadata

Every artifact should contain metadata at the top of the document.

Example:

```yaml
Artifact:
  Name:
  Version:
  Status:
  Owner:
  Reviewers:
  Consumers:
  Created:
  Updated:
  Dependencies:
  RelatedArtifacts:
```

This metadata allows both humans and AI agents to understand the artifact's role.

---

# Artifact Ownership

Each artifact has exactly one primary owner.

Example:

| Artifact               | Owner              |
| ---------------------- | ------------------ |
| Discovery Report       | Business Analyst   |
| PRD                    | Product Manager    |
| Architecture           | Solution Architect |
| Database Design        | Database Architect |
| API Specification      | API Architect      |
| UI Specification       | UX Designer        |
| Frontend Specification | Frontend Lead      |
| Backend Specification  | Backend Lead       |
| Test Plan              | QA Lead            |
| Deployment Guide       | DevOps Lead        |

Owners are responsible for creating and maintaining the artifact.

---

# Artifact Consumers

Artifacts are produced for other agents.

Example:

```
Discovery Report

↓

Product Manager

↓

PRD

↓

Solution Architect

↓

Architecture

↓

Database Architect

↓

Database Design
```

Every artifact should identify its downstream consumers.

---

# Artifact Dependencies

Artifacts should never be created in isolation.

Example:

PRD depends on:

- Discovery Report

Architecture depends on:

- PRD

Database Design depends on:

- Architecture
- PRD

API Specification depends on:

- Architecture
- Database Design

Frontend Specification depends on:

- PRD
- API Specification
- UI Specification

Backend Specification depends on:

- PRD
- API Specification
- Database Design

This dependency chain ensures consistency across the project.

---

# Artifact Versioning

Artifacts evolve over time.

Suggested versioning:

- 0.x → Draft
- 1.0 → Initial Approval
- 1.1 → Minor Update
- 2.0 → Major Revision

Every significant change should update the version.

---

# Artifact Storage

Artifacts should be stored in predictable locations.

Example:

```
docs/
    discovery.md
    PRD.md
    architecture.md

database/
    database-design.md

api/
    openapi.yaml

design/
    ui-specification.md

tests/
    test-plan.md

deployment/
    deployment-guide.md
```

AI agents should never need to guess where artifacts are located.

---

# Artifact Validation

Before an artifact is approved, it must satisfy:

- Completeness
- Accuracy
- Consistency
- Traceability
- Review status
- Version correctness
- Dependency validation

Validation rules are defined in the Quality Gates document.

---

# Artifact Handoff

Artifacts move through formal handoffs.

```
Owner
    ↓
Review
    ↓
Approval
    ↓
Consumer
```

Consumers should only use approved artifacts.

Draft artifacts must not be used for implementation unless explicitly authorized.

---

# Artifact Relationships

Artifacts form a dependency graph.

```
Discovery
      │
      ▼
PRD
      │
      ▼
Architecture
      │
      ▼
Database
      │
      ▼
API
      │
      ▼
Frontend
      │
      ▼
Backend
      │
      ▼
Testing
      │
      ▼
Deployment
```

Changes to upstream artifacts may require downstream artifacts to be reviewed and updated.

---

# Artifact Status

Recommended statuses:

- Draft
- In Review
- Revision Required
- Approved
- Baseline
- Deprecated
- Archived

Only **Approved** or **Baseline** artifacts should be consumed by downstream agents.

---

# Benefits

Artifact-Driven Development provides:

- Better collaboration between AI agents
- Clear ownership
- Predictable workflows
- Easier auditing
- Improved traceability
- Better documentation
- Reduced implementation errors
- Easier onboarding
- Vendor independence

---

# Relationship to AI Agents

AI agents do not own the project.

AI agents own artifacts.

Each agent has one responsibility:

- Read approved artifacts.
- Produce one high-quality artifact.
- Submit it for review.
- Hand it to the next agent.

This creates a structured engineering pipeline rather than a sequence of unrelated prompts.

---

# Guiding Principle

> Prompts are temporary.

> Artifacts are permanent.

ASF treats artifacts—not prompts or conversations—as the primary assets of a software project.

This principle ensures that knowledge is retained, reusable, reviewable, and transferable across people, teams, and AI models.
