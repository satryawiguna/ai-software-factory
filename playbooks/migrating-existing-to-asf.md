# Playbook: Migrating an Existing Project to ASF

**Use when**: Adopting ASF for an existing codebase that was built without it

---

## Overview

You don't need to start over. Migrate incrementally. Focus on the artifacts that provide the most value first.

---

## Migration Strategy

### Phase 1: Document What Exists (Week 1-2)

**Goal**: Create ASF artifacts that describe the current system.

1. **Write a Retrospective PRD** — Document what the system actually does, personas, and requirements inferred from existing code. Don't guess — verify with stakeholders.

2. **Document Architecture** — Map the existing system:
   - System context (what systems does it interact with?)
   - Container architecture (what services, databases, queues exist?)
   - Document undocumented decisions (why was technology X chosen?)
   - Create ADRs for existing decisions (even if they were made long ago)

3. **Infer Database Design** — Generate ERD from existing schema
   - Note any inconsistencies or issues in the current schema

4. **Document API** — Generate OpenAPI spec from existing routes
   - Note inconsistencies in error handling, pagination, auth

### Phase 2: Identify Gaps (Week 3)

**Goal**: Identify what's missing from the existing system.

1. Compare documented artifacts against ASF quality gate criteria
2. Identify missing sections, untested features, undocumented decisions
3. Prioritize gaps by risk:
   - **Critical**: Security gaps, missing error handling, untested critical paths
   - **Major**: Missing documentation, inconsistent patterns
   - **Minor**: Style inconsistencies, minor documentation gaps

### Phase 3: Remediate (Week 4+)

**Goal**: Fix the most important gaps.

1. Fix critical security gaps first
2. Add missing tests for critical paths
3. Document ADRs for key architectural decisions
4. Standardize patterns (error handling, pagination, naming)
5. Add CI/CD validation for artifacts

### Phase 4: Go Forward (Ongoing)

**Goal**: Follow ASF for all new features.

1. All new features follow the full ASF lifecycle
2. Existing code is updated incrementally as features touch it (Boy Scout Rule)
3. Artifacts are maintained alongside the code

---

## Artifact Priority for Migration

| Priority | Artifact                     | Why                            |
| -------- | ---------------------------- | ------------------------------ |
| P1       | Architecture Document + ADRs | Understanding the system       |
| P1       | PRD                          | Understanding the requirements |
| P2       | API Specification            | API consumers need this        |
| P2       | Test Plan                    | QA needs this                  |
| P3       | Database Design              | Development reference          |
| P3       | Deployment Guide             | Operations reference           |
| P4       | UI/UX Specification          | Frontend reference             |

---

## Common Challenges

- **"We don't have time to document"** — Document as you go. Start with a lightweight PRD and expand.
- **"The code is the documentation"** — Code tells you WHAT, not WHY. ADRs capture the WHY.
- **"We've been doing it this way for years"** — Start with P1 artifacts. Show value before asking for full adoption.
