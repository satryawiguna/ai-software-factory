# Workflow 09: Quality Assurance

**Lifecycle Phase**: 9 of 12
**Owner**: QA Lead
**Quality Gate**: Gate 8 — QA Review

---

## Purpose

Verify that the implemented software satisfies all requirements through systematic testing, defect tracking, and quality reporting.

---

## Inputs

| Input               | Source                |
| ------------------- | --------------------- |
| PRD                 | Product Manager       |
| API Specification   | API Architect         |
| UI/UX Specification | UX Designer           |
| Implementation Plan | Frontend/Backend Lead |
| Working Software    | Development Team      |

---

## Steps

### Step 1: Review Specifications

- Understand requirements, acceptance criteria, and test expectations
- Review API contracts for integration testing
- Review UI flows for E2E testing

### Step 2: Set Up Test Environment

- Provision or verify test environment
- Seed test data
- Configure test tools and frameworks

### Step 3: Execute Test Plan

- Run unit tests (automated)
- Run integration tests (automated)
- Execute E2E test scenarios
- Perform exploratory testing
- Run performance tests (if applicable)
- Run security tests (SAST, dependency scan)

### Step 4: Track Defects

- Log all defects with severity (P0-P3)
- Link defects to requirements (FR IDs)
- Assign to development team for resolution
- Verify fixes and close resolved defects

### Step 5: Verify Acceptance Criteria

- Walk through each user story's acceptance criteria
- Verify happy path, error path, and edge cases
- Document any criteria not met

### Step 6: Produce Quality Report

- Compile findings, scores, and defect summary
- Score quality dimensions (1-5)
- Make decision: Approved / Revision Required
- Produce Quality Report following `templates/Quality-Report.md`

---

## Outputs

| Output     | Format        | Destination                 |
| ---------- | ------------- | --------------------------- |
| QA Report  | Markdown      | `docs/reviews/qa-review.md` |
| Defect Log | Issue tracker | GitHub Issues / Jira        |

---

## Quality Gate: Gate 8 — QA Review

**Reviewer**: Product Manager, Development Team

**Checklist**: `checklists/qa-review.md`

**Key Criteria**:

- All FRs have corresponding test cases
- No P0 (critical) defects open
- Test cases cover happy path, error path, edge cases
- Entry and exit criteria satisfied
- Regression tests pass

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to DevOps Lead for deployment
