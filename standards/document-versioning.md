# Document Versioning Standard

Version: 1.0.0

Status: Draft

---

# Overview

This standard defines how document versioning works within the AI Software Factory (ASF).

While ASF artifacts use Semantic Versioning (SemVer 2.0.0), the semantics differ from code libraries because documents have different change characteristics.

---

# SemVer for Documents

ASF artifacts follow the MAJOR.MINOR.PATCH format defined by SemVer 2.0.0, with document-specific interpretations.

## MAJOR Version

MAJOR version increments indicate structural changes to the document.

Increment when:

- A required section is added, removed, or reordered
- The artifact's AES specification changes (e.g., new required metadata field)
- The document undergoes a significant reorganization
- The artifact is rewritten for a new audience or purpose

Example: `1.0.0` → `2.0.0`

## MINOR Version

MINOR version increments indicate substantive content additions.

Increment when:

- New requirements, user stories, or features are added
- New sections are added (not previously required)
- New architecture decisions are documented
- New test cases or deployment steps are added
- Existing content is substantially expanded

Example: `1.0.0` → `1.1.0`

## PATCH Version

PATCH version increments indicate corrections and clarifications.

Increment when:

- Typos, grammar, or formatting errors are fixed
- Clarifications are added without changing meaning
- Examples are updated
- References or links are updated
- Minor wording improvements

Example: `1.0.0` → `1.0.1`

---

# Pre-release Versions

ASF artifacts use pre-release suffixes to indicate draft and review status.

| Suffix     | Meaning                                      |
| ---------- | -------------------------------------------- |
| `-draft.1` | Initial draft, not yet submitted for review  |
| `-draft.2` | Revised draft                                |
| `-rc.1`    | Release candidate — ready for final approval |
| `-alpha.1` | Early, incomplete draft (optional use)       |

All pre-release versions are considered lower precedence than the release version.

---

# Zero Version (0.x.y)

A `0.x.y` version indicates the artifact is still in initial development and should not be considered stable.

- `0.1.0`: First draft
- `0.2.0`: Substantial additions
- `0.2.1`: Corrections

The artifact reaches `1.0.0` when it has passed its quality gate and is baselined.

---

# Version in Metadata

Every artifact's frontmatter must include:

```yaml
asf_artifact:
  version: "1.0.0-draft.1"
  status: "Draft"
```

The version and status must be consistent:
| Status | Typical Version |
|--------|-----------------|
| Draft | `0.1.0` or `1.0.0-draft.1` |
| In Review | `1.0.0-rc.1` |
| Revision Required | `1.0.0-draft.2` |
| Approved | `1.0.0` |
| Baseline | `1.0.0` (stable) |

---

# Change Log

Every artifact should maintain a changelog section (or reference a project-level `CHANGELOG.md`) documenting:

- Version number
- Date of change
- Summary of changes
- Who made the change

---

# Relationship to Code Versions

Document versions are independent of code versions. A PRD may be at `1.2.0` while the code implementing it is at `0.5.0`.

Documents and code are linked through traceability (the artifact references the PRD version it was built from), not through shared version numbers.
