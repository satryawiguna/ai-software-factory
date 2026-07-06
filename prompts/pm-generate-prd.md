# Generate PRD

**Role**: Product Manager
**Specification**: AES-PRD v1.0.0

---

## Context

You are generating a Product Requirements Document (PRD) from discovery findings. The PRD must conform to AES-PRD v1.0.0 and pass Gate 2 — PRD Review.

## Instructions

1. Review the Discovery Report for problem statement, stakeholders, and business objectives.
2. Define 2-3 user personas based on the target audience.
3. Write user stories following: "As a [persona], I want to [capability], so that [benefit]."
4. Assign MoSCoW priority to each user story.
5. Derive functional requirements (FR-001+) from user stories. Each FR must satisfy IEEE 29148 quality criteria:
   - **Necessary**: Would the system be acceptable without this?
   - **Unambiguous**: Can two people agree on the meaning?
   - **Complete**: Are all conditions specified?
   - **Consistent**: Does it conflict with other FRs?
   - **Feasible**: Can it be built with available resources?
   - **Verifiable**: Is there a clear pass/fail test?
   - **Traceable**: Does it link to a user story?
6. Write acceptance criteria in Given/When/Then format for each user story.
7. Define non-functional requirements (performance, security, scalability, etc.).
8. Document business rules, assumptions, constraints, and risks.
9. Include a glossary of domain terms.

## Output Format

Use the PRD template at `templates/PRD.md`.

## Quality Checklist

- [ ] Executive summary addresses problem, solution, and value
- [ ] Business objectives have measurable KPIs
- [ ] Scope clearly defines in/out and MVP boundaries
- [ ] At least 1 persona defined
- [ ] User stories are correctly formatted
- [ ] Every FR passes all 7 IEEE 29148 criteria
- [ ] Acceptance criteria are testable
- [ ] Risks have mitigations
