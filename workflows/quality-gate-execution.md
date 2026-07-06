# Quality Gate Execution

Version: 1.0.0

Status: Draft

---

# Overview

This document defines the standardized process for executing any quality gate within the AI Software Factory.

All 9 gates follow the same execution process, with gate-specific criteria from `checklists/`.

---

# Gate Execution Process

```mermaid
flowchart TD
  A[Artifact Submitted] --> B[Identify Gate]
  B --> C[Load Checklist]
  C --> D[Validate Artifact]
  D --> E{Passes Checklist?}
  E -->|Yes| F[Score Dimensions]
  E -->|No| G[Document Findings]
  F --> G
  G --> H[Produce Quality Report]
  H --> I{Make Decision}
  I -->|Approved| J[Baseline Artifact]
  I -->|Approved w/ Recs| J
  I -->|Revision Required| K[Return to Owner]
  I -->|Rejected| K
  J --> L[Notify Downstream Consumers]
  K --> M[Track Revisions]
```

---

# Step-by-Step

## Step 1: Identify the Gate

Determine which gate applies based on the artifact type:

| Artifact                     | Gate                           | Checklist                             |
| ---------------------------- | ------------------------------ | ------------------------------------- |
| Discovery Report             | Gate 1 — Discovery Review      | `checklists/discovery-review.md`      |
| PRD                          | Gate 2 — PRD Review            | `checklists/prd-review.md`            |
| Architecture Document        | Gate 3 — Architecture Review   | `checklists/architecture-review.md`   |
| Database Design              | Gate 4 — Database Review       | `checklists/database-review.md`       |
| API Specification            | Gate 5 — API Review            | `checklists/api-review.md`            |
| UI/UX Specification          | Gate 6 — UI/UX Review          | `checklists/ui-ux-review.md`          |
| Implementation Plan          | Gate 7 — Implementation Review | `checklists/implementation-review.md` |
| Working Software + Test Plan | Gate 8 — QA Review             | `checklists/qa-review.md`             |
| Deployment Guide             | Gate 9 — Deployment Review     | `checklists/deployment-review.md`     |

## Step 2: Load the Checklist

Open the relevant checklist from `checklists/`. Each checklist contains:

- **Completeness checks**: Are all required sections populated?
- **Quality checks**: Does the artifact meet quality standards?
- **Traceability checks**: Are all elements traceable upstream?

## Step 3: Validate the Artifact

For each checklist item:

- Mark ✅ if the criterion is satisfied
- Mark ❌ if the criterion is not satisfied
- Mark ⚠️ if the criterion is partially satisfied

Optionally run automated validation:

- JSON Schema validation: `ajv validate -s schemas/aes-X.schema.json -d docs/artifact.md`
- YAML frontmatter validation
- Cross-reference validation

## Step 4: Score Quality Dimensions

Score each applicable dimension on a scale of 1-5:

| Score | Meaning                                                   |
| ----- | --------------------------------------------------------- |
| 5     | Excellent — exceeds expectations                          |
| 4     | Good — meets expectations with minor room for improvement |
| 3     | Acceptable — meets minimum requirements                   |
| 2     | Needs Improvement — below expectations                    |
| 1     | Unacceptable — does not meet requirements                 |

The following dimensions are scored for every gate:

- **Completeness**: Are all required sections populated?
- **Accuracy**: Is the content correct?
- **Consistency**: Is there internal consistency?
- **Traceability**: Are upstream requirements traceable?
- **Clarity**: Is the artifact unambiguous?

Additional dimensions may apply per gate (Security Impact, Performance Impact, etc.).

## Step 5: Document Findings

For each failed or partially-satisfied criterion, document a finding:

| Field              | Description                           |
| ------------------ | ------------------------------------- |
| **ID**             | F-001, F-002, etc.                    |
| **Category**       | Which quality dimension               |
| **Severity**       | Critical / Major / Minor / Suggestion |
| **Description**    | What was found                        |
| **Location**       | Section or element in the artifact    |
| **Recommendation** | How to address                        |

## Step 6: Make Decision

Based on findings and scores, choose a decision:

| Decision                          | Meaning                          | Criteria                          |
| --------------------------------- | -------------------------------- | --------------------------------- |
| **Approved**                      | Artifact passes all criteria     | No critical or major findings     |
| **Approved with Recommendations** | Minor issues to address          | Minor findings only, no blockers  |
| **Revision Required**             | Must be fixed before consumption | Critical or major findings exist  |
| **Rejected**                      | Fundamental flaws                | Artifact needs fundamental rework |

## Step 7: Produce Quality Report

Create a Quality Report following `templates/Quality-Report.md` containing:

- Review summary (artifact, reviewer, gate, decision)
- Validation summary
- All findings
- Quality scores
- Decision with conditions

## Step 8: Execute Decision

**If Approved / Approved with Recommendations**:

1. Update artifact status to "Approved"
2. Baseline the artifact
3. Notify downstream consumers via handoff protocol
4. Track recommendations for next version

**If Revision Required / Rejected**:

1. Update artifact status to "Revision Required"
2. Return artifact to owner with required revisions list
3. Track revision progress
4. Re-review when resubmitted

---

# Re-review Process

When an artifact is returned for revision:

1. Owner addresses all required revisions
2. Artifact version is incremented (PATCH for minor fixes, MINOR for significant changes)
3. Artifact status is updated to "Draft"
4. Artifact is resubmitted for review
5. Re-review focuses on:
   - Previously identified findings (are they resolved?)
   - Any new issues introduced by the revision
6. Only the affected quality dimensions may be re-scored (full re-score optional)

---

# Quality Report Template

See `templates/Quality-Report.md` and `schemas/aes-qr.schema.json`.

---

# See Also

- `contracts/quality-gate-interface.md` — Input/output interface specification
- `checklists/` — Gate-specific checklists
- `docs/07-quality-gates.md` — Quality Gate definitions and dimensions
