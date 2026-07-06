# AES-QR: Quality Report Specification

Version: 1.0.0

Status: Draft

---

# Overview

AES-QR defines the required structure, metadata, engineering objects, quality criteria, and relationships for Quality Report artifacts within the AI Software Factory.

Every Quality Report produced within ASF must conform to this specification.

---

# Purpose

The Quality Report artifact exists to:

- Document the outcome of a quality gate review for any engineering artifact.
- Provide a standardized format for findings, scores, and decisions.
- Enable traceability of quality assessments across the project lifecycle.
- Serve as a historical record of engineering quality decisions.

---

# Ownership

| Role               | Responsibility                           |
| ------------------ | ---------------------------------------- |
| **QA Lead**        | Primary owner — produces quality reports |
| **Artifact Owner** | Subject — the artifact being reviewed    |

---

# Required Metadata

```yaml
---
asf_artifact:
  name: "Quality Report — [Artifact Name]"
  version: "1.0.0-draft.1"
  status: "Draft"
  specification: "AES-QR v1.0.0"
  owner: "QA Lead"
  reviewers: []
  consumers:
    - "Project Sponsor"
    - "Artifact Owner"
    - "Downstream Consumers"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "[Artifact under review]"
  related_artifacts: []
  quality_gate: "N/A — this IS a quality gate output"
---
```

---

# Required Sections

## 1. Review Summary

Provide an overview of the review.

Must include:

- **Artifact reviewed**: Name and version of the artifact under review
- **Reviewer**: Name/role of the reviewer
- **Review date**: When the review was conducted
- **Gate**: Which quality gate (Gate 1–9)
- **Overall decision**: Approved / Approved with Recommendations / Revision Required / Rejected

## 2. Validation Summary

Provide a narrative summary of the validation process.

Must include:

- What was validated
- Validation approach (automated checks, manual review, AI-assisted review)
- Key strengths identified
- Key weaknesses identified

## 3. Findings

Document specific findings from the review.

Each finding must include:

- **ID**: Unique identifier (e.g., F-001)
- **Category**: Completeness / Accuracy / Consistency / Traceability / Clarity / Maintainability / Security / Performance / Testability / Documentation
- **Severity**: Critical / Major / Minor / Suggestion
- **Description**: What was found
- **Location**: Specific section or element of the artifact
- **Recommendation**: How to address the finding

## 4. Risks

Document risks identified during the review.

Each risk must include:

- **ID**: Unique identifier (e.g., QR-RISK-001)
- **Description**: Risk scenario
- **Impact**: High / Medium / Low
- **Likelihood**: High / Medium / Low
- **Mitigation**: Recommended action

## 5. Recommendations

Provide actionable recommendations for improvement.

Each recommendation must include:

- **ID**: Unique identifier (e.g., R-001)
- **Finding reference**: Links to related finding
- **Recommendation**: Actionable suggestion
- **Priority**: High / Medium / Low
- **Owner**: Who should address this

## 6. Quality Scores

Score each applicable quality dimension.

Must include the following table:

| Dimension             | Score (1-5) | Notes |
| --------------------- | ----------- | ----- |
| Completeness          |             |       |
| Accuracy              |             |       |
| Consistency           |             |       |
| Traceability          |             |       |
| Clarity               |             |       |
| Maintainability       |             |       |
| Security Impact       |             |       |
| Performance Impact    |             |       |
| Testability           |             |       |
| Documentation Quality |             |       |

**Scoring scale**:

- 5 = Excellent
- 4 = Good
- 3 = Acceptable
- 2 = Needs Improvement
- 1 = Unacceptable

## 7. Decision

State the final decision and conditions.

Must include:

- **Decision**: Approved / Approved with Recommendations / Revision Required / Rejected
- **Conditions**: If "Approved with Recommendations", list conditions that must be met
- **Required revisions**: If "Revision Required", list specific changes needed
- **Deadline**: When revisions must be completed

---

# Optional Sections

| Section                          | When to Include                                                   |
| -------------------------------- | ----------------------------------------------------------------- |
| **Automated Validation Results** | When automated tools were used (schema validation, linting, etc.) |
| **Reviewer Notes**               | Additional context or observations                                |

---

# Engineering Objects

| Object             | Fields                                                        |
| ------------------ | ------------------------------------------------------------- |
| **Finding**        | ID, Category, Severity, Description, Location, Recommendation |
| **Risk**           | ID, Description, Impact, Likelihood, Mitigation               |
| **Recommendation** | ID, FindingRef, Recommendation, Priority, Owner               |
| **QualityScore**   | Dimension, Score, Notes                                       |

---

# Quality Gate Criteria

This artifact documents quality gate outcomes — it does not itself require a quality gate. However, it should be:

- **Accurate**: Scores and findings reflect the artifact's true state
- **Actionable**: Recommendations can be directly acted upon
- **Traceable**: Every finding links to a specific artifact element

---

# Downstream Consumers

| Role                 | Purpose                                  |
| -------------------- | ---------------------------------------- |
| Project Sponsor      | Visibility into quality status           |
| Artifact Owner       | Action items for revision                |
| Downstream Consumers | Risk awareness before consuming artifact |

---

# Related Documents

- `docs/07-quality-gates.md` — Quality Gate definitions
- `checklists/` — Gate-specific checklists used to produce this report
- `templates/Quality-Report.md` — Template implementing this specification
- `schemas/aes-qr.schema.json` — Machine-validatable schema
