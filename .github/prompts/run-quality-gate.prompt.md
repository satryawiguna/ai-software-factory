---
description: "Run a quality gate on an artifact. Use when an artifact is ready for review."
agent: asf-qa-lead
---

Run the specified quality gate on the provided artifact.

1. Identify the artifact type and corresponding gate (Gate 1-9)
2. Load the checklist from `checklists/`
3. Evaluate the artifact against all checklist criteria
4. Score each applicable quality dimension (1-5)
5. Document findings with severity levels
6. Produce a Quality Report following `templates/Quality-Report.md`
7. State the decision: Approved / Approved with Recommendations / Revision Required / Rejected
