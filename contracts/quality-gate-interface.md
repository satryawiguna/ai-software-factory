# Quality Gate Interface

Version: 1.0.0

Status: Draft

---

# Overview

This document defines the standardized input/output interface for executing quality gates within the AI Software Factory.

Every quality gate follows this interface, ensuring consistency across all 9 gates.

---

# Gate Execution Flow

```mermaid
flowchart TD
  A[Artifact Created] --> B[Gate Triggered]
  B --> C[Run Checklist]
  C --> D[Score Dimensions]
  D --> E[Generate Findings]
  E --> F[Produce Quality Report]
  F --> G{Decision}
  G -->|Approved| H[Artifact Baselined]
  G -->|Approved w/ Recs| H
  G -->|Revision Required| I[Artifact Returned to Owner]
  G -->|Rejected| I
  H --> J[Available for Downstream Consumption]
```

---

# Input Interface

Every quality gate expects the following inputs:

| Input                   | Type                   | Description                                 | Required |
| ----------------------- | ---------------------- | ------------------------------------------- | -------- |
| Artifact                | Markdown / YAML / JSON | The artifact being validated                | Yes      |
| Specification           | Reference (AES-X)      | Which AES spec the artifact must conform to | Yes      |
| Checklist               | Markdown               | Gate-specific checklist                     | Yes      |
| Previous Quality Report | Reference (optional)   | If this is a re-review                      | No       |

---

# Output Interface

Every quality gate produces the following output:

| Output                 | Type              | Description                                                    |
| ---------------------- | ----------------- | -------------------------------------------------------------- |
| Quality Report         | Markdown (AES-QR) | Structured report with findings, scores, decision              |
| Artifact Status Update | Status Change     | Updates artifact status: "Approved", "Revision Required", etc. |

---

# Quality Report Schema

The Quality Report must conform to AES-QR and include:

```yaml
review_summary:
  artifact_name: "..."
  artifact_version: "..."
  reviewer: "..."
  review_date: "YYYY-MM-DD"
  gate: "Gate N — Name"
  overall_decision: "Approved" | "Approved with Recommendations" | "Revision Required" | "Rejected"

validation_summary: "..."

findings:
  - id: "F-001"
    category: "Completeness"
    severity: "Major"
    description: "..."
    location: "..."
    recommendation: "..."

quality_scores:
  completeness: 4
  accuracy: 3
  # ... all applicable dimensions

decision:
  decision: "Approved with Recommendations"
  conditions: "..."
  required_revisions: ["..."]
  deadline: "YYYY-MM-DD"
```

---

# Gate Decision Rules

| Decision                          | Meaning                                                      | Action Required                                           |
| --------------------------------- | ------------------------------------------------------------ | --------------------------------------------------------- |
| **Approved**                      | Artifact meets all criteria                                  | Baseline artifact, make available downstream              |
| **Approved with Recommendations** | Artifact is acceptable but has minor issues                  | Baseline artifact, track recommendations for next version |
| **Revision Required**             | Artifact has issues that must be fixed before downstream use | Return to owner with required revisions list              |
| **Rejected**                      | Artifact has fundamental flaws                               | Return to owner; may require upstream rework              |

---

# Re-review Process

When an artifact is returned for revision:

1. Owner addresses all required revisions
2. Artifact version is incremented (PATCH or MINOR)
3. Artifact is resubmitted for review
4. Previous quality report is referenced for re-review
5. Re-review focuses on:
   - Previously identified findings (are they resolved?)
   - Any new issues introduced by the revision
