# Workflow 05: API Design

**Lifecycle Phase**: 5 of 12
**Owner**: API Architect
**Quality Gate**: Gate 5 — API Review

---

## Purpose

Define stable, versioned, consistent API contracts that enable parallel frontend and backend development with clear documentation and error handling.

---

## Inputs

| Input                 | Source             |
| --------------------- | ------------------ |
| Architecture Document | Solution Architect |
| Database Design       | Database Architect |

---

## Steps

### Step 1: Review Architecture & DB Design

- Understand system boundaries and integration patterns
- Review data entities for API schema design
- Identify which containers expose APIs

### Step 2: Define API Design Principles

- Protocol: REST, GraphQL, gRPC, or hybrid
- Naming: plural nouns, kebab-case
- Versioning: URL path (`/v1/`) or header
- Format: JSON, Protocol Buffers

### Step 3: Define Auth & Authorization

- Authentication method (OAuth 2.0, JWT, API keys)
- Token structure and claims
- Authorization model (RBAC/ABAC)
- Rate limiting policy

### Step 4: Design Endpoint Catalog

- Group endpoints by domain/resource
- For each endpoint: method, path, summary, description
- Define request parameters (path, query, headers)
- Define response schemas and status codes

### Step 5: Design Error Handling

- Standard error response format
- Canonical error codes (VALIDATION_ERROR, NOT_FOUND, etc.)
- HTTP status code mapping

### Step 6: Define Pagination & Filtering

- Pagination method (cursor recommended)
- Request/response format
- Filtering and sorting conventions

### Step 7: Document Rate Limiting

- Default limits per window
- Response headers
- Over-limit behavior (429 response)

### Step 8: Produce API Specification

- Compile into API Specification following `templates/API-Specification.md`
- Create or update `api/openapi.yaml`
- Submit for Gate 5 — API Review

---

## Outputs

| Output            | Format   | Destination                 |
| ----------------- | -------- | --------------------------- |
| API Specification | Markdown | `docs/api-specification.md` |
| OpenAPI Spec      | YAML     | `api/openapi.yaml`          |

---

## Quality Gate: Gate 5 — API Review

**Reviewer**: Solution Architect, Frontend Lead, Backend Lead

**Checklist**: `checklists/api-review.md`

**Key Criteria**:

- All endpoints cataloged with methods, paths, schemas
- Auth method defined for all endpoints
- Error format is consistent across all endpoints
- Pagination convention is defined
- Examples provided for key endpoints
- Validatable as OpenAPI 3.1

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to Frontend Lead, Backend Lead, QA Lead
