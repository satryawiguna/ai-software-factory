# ASF Meta Model

Version: 1.0.0

Status: Draft

---

# Overview

The ASF Meta Model defines the fundamental concepts that make up the AI Software Factory ecosystem.

Rather than describing software projects directly, the Meta Model describes the concepts used to build software engineering systems.

Every document, engineering artifact, AI role, workflow, template, schema, and quality gate within ASF must be traceable back to this Meta Model.

The Meta Model is the highest level of abstraction within ASF.

---

# Purpose

The Meta Model exists to:

- Establish a common engineering language.
- Eliminate duplicated definitions.
- Standardize relationships between concepts.
- Enable automation.
- Improve interoperability between AI models.
- Provide a stable foundation for ASF evolution.

---

# Design Principles

The Meta Model follows several principles:

- Single Source of Truth
- Separation of Concerns
- Reusability
- Explicit Relationships
- Traceability
- Extensibility
- Vendor Independence

---

# Core Concepts

ASF is built from ten core concepts.

## 1. Project

A Project is the highest-level container.

A project owns:

- Artifacts
- Roles
- Workflows
- Knowledge
- Decisions
- Quality Reports

Every engineering activity belongs to exactly one project.

---

## 2. Artifact

An Artifact is a permanent engineering deliverable.

Examples include:

- Discovery Report
- PRD
- Architecture Document
- Database Design
- API Specification
- UI Specification
- Test Plan
- Deployment Guide

Artifacts are version-controlled.

Artifacts become the project's source of truth.

---

## 3. Role

A Role represents an engineering responsibility.

Examples:

- Product Manager
- Business Analyst
- Solution Architect
- Database Architect
- API Architect
- Frontend Lead
- Backend Lead
- QA Lead
- Security Lead
- DevOps Lead

Roles produce and consume artifacts.

---

## 4. Workflow

A Workflow defines an ordered sequence of engineering activities.

Examples:

- Product Discovery
- Architecture Design
- Sprint Planning
- Release Management

Workflows orchestrate roles and artifacts.

---

## 5. Engineering Object

Engineering Objects are reusable building blocks used inside artifacts.

Examples:

- Requirement
- User Story
- Persona
- Feature
- Epic
- Acceptance Criteria
- Business Rule
- Risk
- Assumption
- Constraint

Engineering Objects should be defined once and reused everywhere.

---

## 6. Quality Gate

A Quality Gate validates engineering artifacts before they move to the next workflow stage.

Quality Gates ensure:

- Completeness
- Accuracy
- Consistency
- Traceability
- Readiness

---

## 7. Specification

A Specification defines the required structure of an artifact.

Examples:

- AES-PRD
- AES-ARCH
- AES-API

Specifications define structure.

Artifacts implement that structure.

---

## 8. Template

A Template is a reusable presentation of a Specification.

Templates help humans and AI produce consistent engineering documents.

Templates should never redefine the Specification.

---

## 9. Knowledge

Knowledge represents reusable engineering experience.

Examples include:

- Authentication patterns
- Architecture patterns
- Security guidance
- API conventions
- Performance strategies

Knowledge may be shared across multiple projects.

---

## 10. Decision

A Decision records an intentional engineering choice.

Examples:

- Technology stack selection
- Database choice
- Authentication strategy
- Deployment model

Engineering decisions should be documented, versioned, and traceable.

---

# Concept Relationships

The relationships between concepts are summarized below.

| Concept       | Produces        | Consumes            | Governed By   |
| ------------- | --------------- | ------------------- | ------------- |
| Role          | Artifact        | Artifact            | Workflow      |
| Workflow      | Progress        | Artifacts           | Quality Gate  |
| Specification | Structure       | Engineering Objects | AES           |
| Template      | Artifact Layout | Specification       | Standards     |
| Artifact      | Knowledge       | Engineering Objects | Specification |
| Project       | All Concepts    | -                   | Foundation    |

---

# Concept Dependency Graph

```text
Project
│
├── Roles
│     │
│     ├── Produce ───────────────┐
│     ▼                          │
├── Artifacts                     │
│     │                          │
│     ├── Built From ───────► Engineering Objects
│     │
│     ├── Conform To ───────► Specifications
│     │
│     ├── Presented By ─────► Templates
│     │
│     └── Reviewed By ──────► Quality Gates
│
├── Workflows
│
├── Knowledge
│
└── Decisions
```

---

# Traceability Rules

Every engineering artifact should answer the following questions:

- Which project owns me?
- Which role created me?
- Which specification defines me?
- Which workflow produced me?
- Which quality gate approved me?
- Which downstream artifacts depend on me?

If these questions cannot be answered, the artifact is considered incomplete.

---

# Meta Model Rules

1. Every artifact has exactly one owner.
2. Every workflow has defined inputs and outputs.
3. Every role has clearly defined responsibilities.
4. Every artifact conforms to a specification.
5. Every specification is based on reusable engineering objects.
6. Every major artifact passes a quality gate.
7. Every engineering decision is documented.
8. Every reusable lesson becomes knowledge.

---

# Guiding Principle

> ASF is not a collection of prompts.

> ASF is an engineering operating system.

The Meta Model defines the language of that operating system. Every future component of ASF should extend this model rather than invent new concepts.
