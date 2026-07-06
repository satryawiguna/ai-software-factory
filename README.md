# 🚀 AI Software Factory (ASF)

> **Build production-grade software with AI through structured engineering workflows, reusable knowledge, and specialized AI agents.**

---

# Overview

AI Software Factory (ASF) is an open, AI-native software engineering framework designed to transform software ideas into production-ready applications using structured workflows instead of ad-hoc prompting.

Rather than asking an AI to "build an application," ASF treats AI as a multidisciplinary software engineering team consisting of Product Managers, Solution Architects, Database Architects, API Designers, Frontend Engineers, Backend Engineers, QA Engineers, Security Engineers, DevOps Engineers, and Technical Writers.

ASF provides the standards, templates, workflows, prompts, knowledge base, and quality gates required to consistently deliver maintainable, scalable, and production-ready software.

---

# Mission

Create a reusable AI-native software engineering framework that enables developers and teams to build high-quality software faster while maintaining engineering best practices.

---

# Vision

To become a complete operating system for AI-assisted software engineering that is independent of any specific AI model or coding assistant.

ASF should work seamlessly with:

- ChatGPT
- GitHub Copilot
- Claude Code
- Gemini
- Cursor
- Cline
- Roo Code
- Future AI coding assistants

---

# Philosophy

ASF follows one simple principle:

> **Engineering before prompting.**

Instead of relying on random prompts, ASF establishes a complete software engineering lifecycle where every artifact has a clear purpose and every AI agent has a well-defined responsibility.

Planning comes before implementation.

Architecture comes before coding.

Quality comes before speed.

---

# Core Principles

- PRD First
- Architecture Before Code
- API First Design
- AI First Draft
- Human Verification
- Security by Design
- Performance by Design
- Quality Gates
- Reusable Knowledge
- Continuous Improvement
- Vendor Agnostic

---

# Development Lifecycle

Every ASF project follows the same engineering lifecycle.

```
Idea
    ↓
Discovery
    ↓
Business Analysis
    ↓
Product Requirements Document (PRD)
    ↓
System Architecture
    ↓
Database Design
    ↓
API Design
    ↓
UI / UX Design
    ↓
Frontend Planning
    ↓
Backend Planning
    ↓
Implementation
    ↓
Testing
    ↓
Deployment
    ↓
Monitoring
    ↓
Maintenance
```

No stage should be skipped without explicit justification.

---

# AI Team

ASF models software development as a team of specialized AI agents.

| Agent              | Responsibility            |
| ------------------ | ------------------------- |
| Product Manager    | Product discovery and PRD |
| Business Analyst   | Business requirements     |
| Solution Architect | System architecture       |
| Database Architect | Data modeling             |
| API Architect      | API contracts             |
| UX Designer        | User experience           |
| Frontend Lead      | Frontend planning         |
| Backend Lead       | Backend planning          |
| QA Lead            | Test strategy             |
| Security Lead      | Security review           |
| DevOps Lead        | Infrastructure            |
| Technical Writer   | Documentation             |

Each agent has defined responsibilities, inputs, outputs, and quality gates.

---

# Repository Structure

```
ai-software-factory/
│
├── docs/              ← Foundation: vision, principles, lifecycle, meta-model
├── standards/         ← AES specs, versioning, project adaptation guides
├── schemas/           ← JSON Schemas for machine-validatable artifact checks
├── templates/         ← Markdown artifact templates implementing AES specs
├── agents/            ← 12 AI agent role definitions + consolidation guide
├── prompts/           ← Reusable prompt libraries per role
├── checklists/        ← 9 quality gate checklists (Gate 1-9)
├── contracts/         ← Agent handoff protocols and artifact dependency maps
├── workflows/         ← 12 lifecycle workflows + orchestration + gate execution
├── knowledge/         ← Reusable patterns across 6 domains
├── tools/             ← Shell automation scripts
├── playbooks/         ← Scenario runbooks (new project, migration, etc.)
├── examples/          ← Reference implementations (SaaS, API Service)
├── assets/            ← Mermaid architecture diagrams
├── integrations/      ← Platform adapters (Claude, Cursor, Windsurf)
├── .github/           ← Copilot agents, prompts, skills, CI workflow
└── README.md
```

---

# Directory Purpose

## docs/

Project philosophy, standards, architecture, and framework documentation — 8 foundational documents including the Meta Model, Vision, Principles, Development Lifecycle, Artifact-Driven Development (ADD), Canonical Project Structure, Engineering Role Architecture, and Quality Gates.

## standards/

Engineering standards: 10 AES specifications (AES-PRD, AES-ARCH, AES-DB, AES-API, AES-ASYNC, AES-UI, AES-PLAN, AES-TEST, AES-DEPLOY, AES-QR) defining required artifact structure, plus document versioning conventions and project adaptation guidelines for different team sizes.

## schemas/

JSON Schema (2020-12) definitions for machine validation of every artifact type. Includes a shared `artifact-metadata.schema.json` reused via `$ref` by all artifact schemas. See `schemas/README.md` for validation commands.

## templates/

Reusable document templates including PRDs, architecture documents, API specifications, database designs, UI/UX specifications, implementation plans, test plans, deployment guides, quality reports, discovery reports, and architecture decision records (ADRs).

## agents/

Definitions of all 12 AI engineering roles: Product Manager, Business Analyst, Solution Architect, Database Architect, API Architect, UX Designer, Frontend Lead, Backend Lead, QA Lead, Security Lead, DevOps Lead, Technical Writer. Each includes mission, responsibilities, inputs/outputs, workflow, quality gates, and collaboration rules. Includes a role consolidation guide for smaller teams.

## prompts/

Reusable prompt libraries for each AI agent, organized by task: generate PRD, review PRD, conduct discovery, design architecture, document ADRs, design database, design API, design UI/UX, plan frontend, plan backend, generate test plan, produce quality report, security review, and plan deployment.

## workflows/

Step-by-step engineering workflows for all 12 lifecycle phases (Discovery → Requirements → Architecture → Database → API → UX → Planning → Development → QA → Deployment → Monitoring → Continuous Improvement), plus agent handoff orchestration and quality gate execution procedures.

## standards/models/

AES specifications organized by domain: `requirements/` (PRD), `architecture/` (ARCH, DB, API, ASYNC), `products/` (UI), `planning/` (PLAN), `validation/` (TEST, QR), `operations/` (DEPLOY).

## checklists/

Quality assurance checklists for each of the 9 quality gates. Each checklist includes completeness, accuracy, consistency, traceability, and security/performance criteria specific to the artifact being reviewed.

## contracts/

Formal interface contracts: Agent Handoff Protocol (how agents pass artifacts), Artifact Dependency Matrix (ordered dependency map with parallel work opportunities), and Quality Gate Interface (standardized gate execution input/output).

## knowledge/

A growing engineering knowledge base containing 26+ entries across 6 domains:

- **Architecture**: Microservices, Clean Architecture, CQRS/ES, API Gateway, DDD Context Mapping, C4 Conventions, ADR Tooling
- **API**: REST Conventions, Error Handling, Auth Patterns, Async Patterns
- **Database**: Data Modeling, Indexing Strategies, Migration Strategies, Sharding/Partitioning
- **Security**: OWASP Top 10, Auth Strategies, Secrets Management, Secure Coding
- **Technologies**: Frontend Stacks, Backend Stacks, Databases
- **Implementation**: Testing Strategies, CI/CD Patterns, Observability, DDD Patterns

## tools/

Shell automation scripts: `init-project.sh` (bootstrap new ASF project), `validate-artifact.sh` (validate against JSON Schema), `generate-quality-report.sh` (scaffold quality report), `create-agent-prompt.sh` (scaffold new prompt).

## playbooks/

Scenario runbooks for common situations: new project startup, adding a feature to an existing project, migrating an existing codebase to ASF, and rapid prototyping.

## examples/

Reference implementations demonstrating ASF applied to different project types: SaaS Platform (standard tier, full lifecycle) and API Service (small team, fast-path with combined gates).

## assets/

Mermaid diagram visualizations: development lifecycle, meta-model relationships, agent architecture, quality gate flow, and artifact lifecycle state machine.

## integrations/

Platform-specific configuration files for using ASF with different AI coding assistants: Claude Code (`CLAUDE.md`), Cursor (`.cursorrules`), and Windsurf (`.windsurfrules`). Canonical content lives in `agents/` and `prompts/`; platform files reference it.

---

# Quality Gates

ASF introduces mandatory quality gates between every engineering phase.

Examples include:

- PRD Review
- Architecture Review
- Database Review
- API Review
- Security Review
- Testing Review
- Release Review

A project should not move to the next stage until the current quality gate has been successfully completed.

---

# Design Goals

ASF aims to produce software that is:

- Maintainable
- Scalable
- Secure
- Performant
- Testable
- Documented
- Reusable
- AI-Friendly
- Production-Ready

---

# Roadmap

## Phase 1

Foundation

- Vision
- Principles
- Development Lifecycle
- Repository Structure

## Phase 2

Templates

- PRD
- Architecture
- Database
- API
- UI Specification
- Testing

## Phase 3

AI Agents

- Product Manager
- Architect
- Database
- API
- Frontend
- Backend
- QA
- DevOps

## Phase 4

Workflow Engine

- Agent Collaboration
- Handoff Rules
- Quality Gates
- Review Process

## Phase 5

Knowledge Base

- Architecture Patterns
- API Patterns
- Database Patterns
- Authentication
- Payments
- Search
- AI Integrations

## Phase 6

Automation

- ChatGPT Workflow
- GitHub Copilot Workflow
- AI Context Engineering
- Continuous Improvement

---

# Long-Term Goal

The ultimate objective of ASF is not merely to generate code.

It is to establish a repeatable software engineering methodology where AI becomes a trusted engineering partner capable of producing production-grade software through structured collaboration rather than isolated prompts.

ASF should enable developers to consistently transform ideas into reliable, maintainable, and scalable applications regardless of which AI model or coding assistant they choose to use.
