# AI Software Factory — Claude Code Instructions

This project follows the AI Software Factory (ASF) framework.

## Key Directories

- `docs/` — Engineering artifacts (PRD, Architecture, etc.)
- `agents/` — AI role definitions (reference for context)
- `prompts/` — Reusable prompts per role
- `templates/` — Artifact templates
- `checklists/` — Quality gate checklists
- `schemas/` — JSON Schemas for validation
- `contracts/` — Agent handoff protocols

## Core Principles

1. PRD First — No implementation before approved PRD
2. Architecture Before Code — Architecture defined before implementation
3. API First — Interfaces before services
4. Quality Gates — Every phase ends with formal review (Gate 1-9)

## Workflow

When starting work, identify which ASF phase you're in:

- Discovery → PRD → Architecture → DB → API → UI → Plan → Code → QA → Deploy

## Prompt Reference

The `prompts/` directory contains reusable prompts organized by role:

- `prompts/pm-generate-prd.md` — Generate PRD
- `prompts/arch-design-system.md` — Design architecture
- `prompts/dba-design-database.md` — Design database
- `prompts/api-design-api.md` — Design API
- `prompts/ux-design-ui.md` — Design UI/UX
- `prompts/qa-test-plan.md` — Generate test plan
- `prompts/devops-deployment.md` — Plan deployment

## Quality Gates

See `checklists/` for gate-specific review criteria.
