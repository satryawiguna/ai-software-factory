---
name: asf-full-lifecycle
description: "Complete ASF lifecycle from idea to deployed project. Use when starting a new project or major feature."
---

# ASF Full Lifecycle

## When to Use

- Starting a brand new project
- Building a major feature end-to-end
- Onboarding a new team to ASF methodology

## Prerequisites

- Project idea or feature request
- Stakeholder identified

## Procedure

### Phase 1: Discovery

1. Run business analysis to understand the problem
2. Identify stakeholders and their needs
3. Document assumptions, constraints, and risks
4. **Output**: Discovery Report → Gate 1

### Phase 2: Requirements

1. Define user personas and user stories
2. Write functional and non-functional requirements
3. Define acceptance criteria
4. **Output**: PRD → Gate 2

### Phase 3: Architecture

1. Design system context and container architecture
2. Select technology stack
3. Document ADRs for key decisions
4. **Output**: Architecture Document → Gate 3

### Phase 4: Database Design

1. Define entities and relationships
2. Design table structures and indexes
3. Plan migration strategy
4. **Output**: Database Design → Gate 4

### Phase 5: API Design

1. Design API contracts and schemas
2. Define auth, error handling, pagination
3. **Output**: API Specification → Gate 5

### Phase 6: UI/UX Design

1. Design user flows and screen layouts
2. Define design tokens and states
3. **Output**: UI/UX Specification → Gate 6

### Phase 7: Implementation Planning

1. Break implementation into phases and tasks
2. Define folder structure and component hierarchy
3. **Output**: Implementation Plan → Gate 7

### Phase 8: Development

1. Implement features following plans
2. Write unit and integration tests
3. **Output**: Working Software

### Phase 9: QA

1. Execute test plan
2. Track and resolve defects
3. **Output**: Quality Report → Gate 8

### Phase 10: Deployment

1. Configure infrastructure and CI/CD
2. Deploy to production
3. **Output**: Deployment Guide → Gate 9

## Quality Gates

Every phase ends with a quality gate. See `checklists/` for criteria.
