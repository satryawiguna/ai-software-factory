# Workflow 08: Development

**Lifecycle Phase**: 8 of 12
**Owner**: Development Team
**Quality Gate**: Gate 7b — Code Review (sub-gate)

---

## Purpose

Implement features following the approved Implementation Plan, producing working software that satisfies all specification requirements.

---

## Inputs

| Input               | Source                |
| ------------------- | --------------------- |
| Implementation Plan | Frontend/Backend Lead |
| API Specification   | API Architect         |
| UI/UX Specification | UX Designer           |
| Database Design     | Database Architect    |

---

## Steps

### Step 1: Set Up Development Environment

- Clone repository and install dependencies
- Set up local database and environment variables
- Verify build passes

### Step 2: Implement Database Migrations

- Create migration files following migration strategy
- Apply migrations locally
- Verify rollback works

### Step 3: Implement Backend (ordered by dependency)

- Data access layer (repositories, models)
- Business logic layer (services)
- API endpoints (controllers, routes)
- Input validation and error handling
- Authentication and authorization middleware

### Step 4: Implement Frontend (ordered by dependency)

- Component library / base components
- Pages and layouts
- State management and data fetching
- Form validation and error handling
- Responsive styling

### Step 5: Write Tests

- Unit tests for business logic
- Integration tests for API endpoints
- Component tests for UI elements
- Ensure tests pass

### Step 6: Code Review

- Submit PR for review
- Address reviewer feedback
- Ensure CI pipeline passes (lint, test, build)

### Step 7: Self-Verify Against Specs

- Verify implementation matches API Specification
- Verify implementation matches UI/UX Specification
- Verify database design is implemented correctly
- Run acceptance criteria checks

---

## Outputs

| Output           | Format    | Destination             |
| ---------------- | --------- | ----------------------- |
| Working Software | Code      | `frontend/`, `backend/` |
| Test Results     | CI output | CI pipeline             |

---

## Quality Gate: Code Review

**Reviewer**: Frontend Lead / Backend Lead

**Key Criteria**:

- Code follows project conventions
- Unit tests written and passing
- No security vulnerabilities introduced
- Implementation matches specifications
- CI pipeline passes

**Decision Options**: Approved / Changes Requested

**On Approval**: Merge to main branch, hand off to QA Lead
