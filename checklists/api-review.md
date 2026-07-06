# Gate 5 — API Review Checklist

**Validates**: API Specification (AES-API) / Async API Specification (AES-ASYNC)

**Owner**: API Architect

---

## Completeness

- [ ] API design principles are documented
- [ ] Authentication & authorization is defined
- [ ] Base URL and versioning strategy is defined
- [ ] All endpoints are cataloged with methods and paths
- [ ] Request/response schemas are documented
- [ ] Error handling format is defined
- [ ] Pagination & filtering convention is defined
- [ ] Rate limiting is documented

## Consistency

- [ ] Naming conventions are consistent across all endpoints
- [ ] Error response format is uniform
- [ ] Pagination format is consistent

## Security

- [ ] Auth method is defined for all endpoints
- [ ] Protected endpoints require authorization
- [ ] Rate limiting prevents abuse
- [ ] CORS configuration is defined (if applicable)

## Traceability

- [ ] Endpoints map to PRD requirements
- [ ] Endpoints map to architecture components

## Clarity

- [ ] Request/response examples are provided for each endpoint
- [ ] Error codes and their meanings are documented
- [ ] OpenAPI spec is representable (OpenAPI 3.1)

## Decision

- [ ] Approved
- [ ] Approved with Recommendations
- [ ] Revision Required
