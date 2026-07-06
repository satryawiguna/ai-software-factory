# Canonical Project Structure (CPS)

Version: 0.1.0

Status: Draft

---

# Overview

The Canonical Project Structure (CPS) defines the standard repository layout for every software project built using AI Software Factory (ASF).

Its purpose is to eliminate ambiguity by ensuring that every engineering artifact, source file, and supporting asset has a predictable location.

The Canonical Project Structure enables:

- Faster onboarding
- Consistent collaboration
- Reliable AI automation
- Reusable engineering workflows
- Easier maintenance

Every ASF project should follow this structure unless a documented exception is approved.

---

# Design Goals

The Canonical Project Structure is designed to be:

- Predictable
- Technology agnostic
- AI-friendly
- Human-readable
- Scalable
- Modular
- Easy to automate

---

# Repository Layers

Every ASF project is organized into three logical layers.

## Layer 1 — Engineering Layer

Contains all engineering artifacts produced throughout the software development lifecycle.

Examples:

- Discovery Report
- PRD
- Architecture
- Database Design
- API Specification
- UI Specification
- Sprint Plan

These artifacts represent the project's source of truth.

---

## Layer 2 — Knowledge Layer

Contains reusable knowledge that can be shared across multiple projects.

Examples:

- Architecture patterns
- Authentication patterns
- Security guidelines
- Coding standards
- API conventions
- Best practices
- Lessons learned

Knowledge is organizational rather than project-specific.

---

## Layer 3 — Implementation Layer

Contains executable software assets.

Examples:

- Source code
- Tests
- Infrastructure
- Configuration
- Deployment scripts

This layer implements the approved engineering artifacts.

---

# Canonical Directory Structure

```text
project-root/

├── docs/
│   ├── discovery.md
│   ├── PRD.md
│   ├── architecture.md
│   ├── ui-specification.md
│   ├── release-notes.md
│   └── decisions/
│
├── api/
│   ├── openapi.yaml
│   ├── collections/
│   └── examples/
│
├── database/
│   ├── database-design.md
│   ├── migrations/
│   ├── schema/
│   └── seeders/
│
├── frontend/
│
├── backend/
│
├── shared/
│
├── tests/
│   ├── unit/
│   ├── integration/
│   ├── e2e/
│   └── performance/
│
├── deployment/
│   ├── docker/
│   ├── kubernetes/
│   ├── scripts/
│   └── environments/
│
├── assets/
│
├── .github/
│
├── README.md
│
└── CHANGELOG.md
```

---

# Engineering Artifacts

Engineering artifacts should always reside inside the `docs/` directory unless otherwise specified.

| Artifact                      | Location                 |
| ----------------------------- | ------------------------ |
| Discovery Report              | docs/discovery.md        |
| Product Requirements Document | docs/PRD.md              |
| Architecture                  | docs/architecture.md     |
| UI Specification              | docs/ui-specification.md |
| Release Notes                 | docs/release-notes.md    |

The directory structure should remain stable across all ASF projects.

---

# API Assets

The `api/` directory contains machine-readable API artifacts.

Examples:

- OpenAPI Specification
- Postman Collection
- Example Requests
- Example Responses

The OpenAPI document is considered the primary API contract.

---

# Database Assets

The `database/` directory contains:

- Database Design Document
- Entity Relationship Diagram
- Migration Scripts
- Seed Data
- Database Utilities

Database changes should be traceable to approved engineering artifacts.

---

# Source Code

Implementation code should be isolated from engineering documentation.

Examples include:

- Frontend application
- Backend services
- Shared libraries

Implementation should never become the source of truth.

The engineering artifacts remain authoritative.

---

# Tests

The `tests/` directory should mirror the implementation.

Recommended categories include:

- Unit Tests
- Integration Tests
- End-to-End Tests
- Performance Tests

Test cases should trace back to acceptance criteria defined in the PRD.

---

# Deployment

Deployment assets should be version-controlled.

Examples include:

- Dockerfiles
- Kubernetes manifests
- CI/CD workflows
- Infrastructure scripts
- Environment templates

Infrastructure should be reproducible.

---

# Architectural Rules

1. Every artifact has a fixed location.
2. Every AI agent must know where to read inputs.
3. Every AI agent must know where to write outputs.
4. Source code is never the source of truth.
5. Engineering artifacts are authoritative.
6. Knowledge is reusable across projects.
7. Repository organization should remain stable over time.

---

# Guiding Principle

> A predictable repository enables predictable AI behavior.

The Canonical Project Structure minimizes ambiguity, improves collaboration, and provides a stable foundation for Artifact-Driven Development and AI agent orchestration.
