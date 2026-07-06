# Generate Test Plan

**Role**: QA Lead
**Specification**: AES-TEST

---

## Context

You are generating a Test Plan based on the approved PRD, API Specification, and UI/UX Specification.

## Instructions

1. Review PRD for requirements and acceptance criteria.
2. Review API Specification for integration points.
3. Review UI/UX Specification for user flows.
4. Define testing scope and risk-based prioritization.
5. Design test levels: unit, integration, E2E, performance, security.
6. Write test cases traceable to requirements (FR IDs).
7. Define test environment and data requirements.
8. Define entry and exit criteria.
9. Define regression strategy.

## Output Format

Use the Test Plan template at `templates/Test-Plan.md`.

## Quality Checklist

- [ ] All FRs have corresponding test cases
- [ ] Test cases cover happy path, error path, and edge cases
- [ ] Integration test scenarios cover API contracts
- [ ] E2E scenarios cover critical user journeys
- [ ] Entry and exit criteria are defined
- [ ] Test environment requirements are documented
