# AES-API: API Specification

Version: 1.0.0

Status: Draft

---

# Overview

AES-API defines the required structure, metadata, engineering objects, quality criteria, and relationships for API Specification artifacts within the AI Software Factory.

Every API Specification produced within ASF must conform to this specification.

---

# Purpose

The API Specification artifact exists to:

- Define stable, versioned API contracts between system components and external consumers.
- Ensure consistency in endpoint design, error handling, authentication, and documentation.
- Enable parallel development by providing clear contracts for frontend and backend teams.
- Produce or validate the canonical OpenAPI specification file.

---

# Ownership

| Role                   | Responsibility                                               |
| ---------------------- | ------------------------------------------------------------ |
| **API Architect**      | Primary owner — produces and maintains the API Specification |
| **Solution Architect** | Reviewer — ensures alignment with architecture               |
| **Frontend Lead**      | Consumer — uses API spec for frontend integration            |
| **Backend Lead**       | Consumer — uses API spec for backend implementation          |
| **QA Lead**            | Consumer — uses API spec for integration testing             |

---

# Required Metadata

```yaml
---
asf_artifact:
  name: "[Project Name] — API Specification"
  version: "1.0.0-draft.1"
  status: "Draft"
  specification: "AES-API v1.0.0"
  owner: "API Architect"
  reviewers:
    - "Solution Architect"
    - "Frontend Lead"
    - "Backend Lead"
  consumers:
    - "Frontend Lead"
    - "Backend Lead"
    - "QA Lead"
    - "Technical Writer"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
    - "Database Design (AES-DB)"
  related_artifacts:
    - "UI/UX Specification (AES-UI)"
  quality_gate: "Gate 5 — API Review"
---
```

---

# Required Sections

## 1. API Design Principles

Define the conventions governing all endpoints.

Must include:

- **Protocol**: REST, GraphQL, gRPC, or hybrid
- **Naming conventions**: Resource naming (plural nouns, kebab-case for paths)
- **Versioning strategy**: URL path (`/v1/`), header, or query parameter
- **Format**: JSON, Protocol Buffers, etc.
- **Idempotency**: Which methods are idempotent and how

## 2. Authentication & Authorization

Define how the API authenticates and authorizes requests.

Must include:

- **Auth method**: OAuth 2.0 (which flow), JWT, API keys, session cookies
- **Token structure**: Claims included in JWT (sub, roles, permissions, exp)
- **Authorization model**: RBAC, ABAC, or custom; how permissions map to endpoints
- **Rate limiting**: Limits, window, headers returned (`X-RateLimit-Remaining`, `Retry-After`)
- **CORS**: Allowed origins, methods, headers

## 3. Base URL & Versioning

Define the access point and versioning approach.

Must include:

- **Base URL**: `https://api.example.com/v1/`
- **Versioning**: Strategy and transition policy for breaking changes
- **Deprecation policy**: How deprecated endpoints are communicated and sunset

## 4. Endpoint Catalog

Define all API endpoints grouped by domain or resource.

Each endpoint must include:

- **Method**: GET, POST, PUT, PATCH, DELETE
- **Path**: `/v1/resource/{id}`
- **Summary**: One-line description
- **Description**: Detailed behavior description
- **Authentication**: Required / Optional / None
- **Authorization**: Required role or permission
- **Request**: Path params, query params, headers, request body schema
- **Response**: Success response schema, HTTP status codes
- **Error responses**: Per-status error schema (see Error Handling section)

## 5. Request/Response Schemas

Define all data structures used by the API.

Each schema must include:

- **Name**: PascalCase schema name
- **Type**: Object, array, enum, etc.
- **Properties**: Fields with type, format, description, required/optional
- **Example**: Representative example value

## 6. Error Handling

Define a consistent error response format.

Must include:

- **Standard error response body**:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "The request was invalid.",
    "details": [
      {
        "field": "email",
        "issue": "must be a valid email address"
      }
    ],
    "request_id": "req_abc123",
    "timestamp": "2026-07-06T12:00:00Z"
  }
}
```

- **HTTP status code usage**: When to use 400 vs 422 vs 409, etc.
- **Error codes**: Canonical error codes (VALIDATION_ERROR, NOT_FOUND, UNAUTHORIZED, FORBIDDEN, RATE_LIMITED, INTERNAL_ERROR)
- **Error detail structure**: Per-field validation errors, business rule violations

## 7. Pagination & Filtering

Define consistent patterns for collection endpoints.

Must include:

- **Pagination method**: Cursor-based (recommended) vs. offset-based
- **Request format**: `?cursor=abc123&limit=20` or `?page=1&per_page=20`
- **Response format**:

```json
{
  "data": [...],
  "pagination": {
    "cursor": "xyz789",
    "has_more": true,
    "total": 150
  }
}
```

- **Filtering**: `?status=active&created_after=2026-01-01`
- **Sorting**: `?sort=created_at&order=desc`

## 8. Rate Limiting

Define rate limit policies.

Must include:

- **Default limit**: Requests per window
- **Window**: Per second, per minute, per hour
- **Headers**: `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `X-RateLimit-Reset`
- **Over-limit behavior**: HTTP 429 response format

## 9. Webhooks / Events (if applicable)

Define event-driven API capabilities.

Must include:

- **Event types**: Canonical list of events
- **Payload schemas**: Per event type
- **Delivery guarantees**: At-least-once, exactly-once
- **Retry policy**: Retry schedule, max retries, dead letter
- **Webhook registration**: How consumers subscribe

---

# Optional Sections

| Section                 | When to Include                               |
| ----------------------- | --------------------------------------------- |
| **Webhooks / Events**   | When the API publishes events                 |
| **Idempotency Support** | When POST/PATCH must support idempotency keys |
| **Bulk Operations**     | When batch endpoints are provided             |
| **API Changelog**       | When maintaining multiple API versions        |
| **SLA & Support**       | When external consumers have contractual SLAs |
| **Testing / Sandbox**   | When a sandbox environment is provided        |

---

# Engineering Objects

| Object              | Fields                                                                                           |
| ------------------- | ------------------------------------------------------------------------------------------------ |
| **Endpoint**        | Method, Path, Summary, Description, Auth, Authorization, Request[], Response[], ErrorResponses[] |
| **Schema**          | Name, Type, Properties[], Required[], Example, Description                                       |
| **ErrorDefinition** | Code, HTTPStatus, Message, Description, WhenTriggered                                            |
| **WebhookEvent**    | Name, Description, PayloadSchema, DeliveryGuarantee, RetryPolicy                                 |

---

# Quality Gate Criteria

| Dimension             | Criteria                                                             |
| --------------------- | -------------------------------------------------------------------- |
| **Completeness**      | All endpoints, schemas, and error codes are defined                  |
| **Consistency**       | Naming, error format, pagination are consistent across all endpoints |
| **Traceability**      | Every endpoint maps to a PRD requirement or architecture component   |
| **Security**          | Auth method is defined; protected endpoints require authorization    |
| **Clarity**           | Request/response examples are provided for each endpoint             |
| **OpenAPI Alignment** | The spec is representable as a valid `openapi.yaml` (OpenAPI 3.1)    |

---

# Downstream Consumers

| Role             | Artifact Produced            |
| ---------------- | ---------------------------- |
| Frontend Lead    | Frontend Implementation Plan |
| Backend Lead     | Backend Implementation Plan  |
| QA Lead          | Test Plan (AES-TEST)         |
| Technical Writer | API Reference Documentation  |

---

# Related Documents

- `docs/07-quality-gates.md` — Gate 5 — API Review
- `checklists/api-review.md` — Gate 5 checklist
- `templates/API-Specification.md` — Template implementing this specification
- `schemas/aes-api.schema.json` — Machine-validatable schema
- `knowledge/api/` — API patterns, REST conventions, error handling
