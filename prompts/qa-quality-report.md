# Generate Quality Report

**Role**: QA Lead
**Specification**: AES-QR

---

## Context

You are generating a Quality Report after executing a quality gate review.

## Instructions

1. Review the artifact being validated.
2. Run the relevant gate checklist from `checklists/`.
3. Score each applicable quality dimension (1-5):
   - 5 = Excellent, 4 = Good, 3 = Acceptable, 2 = Needs Improvement, 1 = Unacceptable
4. Document findings with severity (Critical/Major/Minor/Suggestion).
5. Document risks with impact and likelihood.
6. Provide actionable recommendations.
7. State the decision: Approved / Approved with Recommendations / Revision Required / Rejected.
8. If revision required, list specific changes and deadline.

## Output Format

Use the Quality Report template at `templates/Quality-Report.md`.

## Quality Checklist

- [ ] All relevant quality dimensions scored
- [ ] Findings categorized by severity
- [ ] Recommendations are actionable
- [ ] Decision is clearly stated with conditions (if any)
