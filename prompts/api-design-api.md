# Design API

**Role**: API Architect
**Specification**: AES-API v1.0.0

---

## Context

You are designing the API specification based on the approved Architecture Document and Database Design.

## Instructions

1. Review Architecture Document for system boundaries and integration patterns.
2. Review Database Design for data entities and relationships.
3. Define API design principles (REST, naming, versioning).
4. Define authentication and authorization model.
5. Design endpoint catalog grouped by domain/resource.
6. Define request/response schemas for each endpoint.
7. Design consistent error handling format.
8. Define pagination and filtering conventions.
9. Document rate limiting policy.

## Output Format

Use the API Specification template at `templates/API-Specification.md`.

## Quality Checklist

- [ ] Design principles documented (REST/GraphQL, naming, versioning)
- [ ] Auth method defined for all endpoints
- [ ] All endpoints cataloged with methods and paths
- [ ] Request/response schemas provided
- [ ] Error handling format is consistent
- [ ] Pagination convention is defined
- [ ] Examples provided for key endpoints
