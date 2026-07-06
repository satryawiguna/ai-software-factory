---
asf_artifact:
  name: "[Project Name] — API Specification"
  version: "0.1.0-draft.1"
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
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
    - "Database Design (AES-DB)"
  quality_gate: "Gate 5 — API Review"
---

# [Project Name] — API Specification

## 1. API Design Principles

- **Protocol**: REST (or GraphQL / gRPC)
- **Naming**: Plural nouns, kebab-case paths
- **Versioning**: URL path (`/v1/`)
- **Format**: JSON

---

## 2. Authentication & Authorization

**Method**: OAuth 2.0 / JWT / API Keys

**Token Claims**: `sub`, `roles`, `permissions`, `exp`

**Rate Limiting**: 1000 req/hr per user, `X-RateLimit-*` headers

---

## 3. Base URL & Versioning

**Base URL**: `https://api.example.com/v1/`

---

## 4. Endpoint Catalog

### [Resource Group]

#### `GET /v1/[resource]`

- **Summary**: List resources
- **Auth**: Required
- **Query**: `?page=1&per_page=20&sort=created_at&order=desc`
- **Response**: `200` — Paginated list

#### `POST /v1/[resource]`

- **Summary**: Create resource
- **Auth**: Required
- **Body**: [Schema reference]
- **Response**: `201` — Created resource

---

## 5. Error Handling

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "The request was invalid.",
    "details": [{ "field": "email", "issue": "must be a valid email address" }],
    "request_id": "req_abc123",
    "timestamp": "2026-07-06T12:00:00Z"
  }
}
```

**Status Codes**: 400 (bad request), 401 (unauthorized), 403 (forbidden), 404 (not found), 409 (conflict), 422 (validation), 429 (rate limited), 500 (internal)

---

## 6. Pagination & Filtering

**Method**: Cursor-based

**Request**: `?cursor=abc123&limit=20`

**Response**:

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

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
