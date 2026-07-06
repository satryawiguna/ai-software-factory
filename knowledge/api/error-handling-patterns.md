# API Error Handling Patterns

---

## Standard Error Response

Every API should return errors in a consistent format:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "The request was invalid.",
    "details": [
      {
        "field": "email",
        "issue": "must be a valid email address",
        "code": "INVALID_FORMAT"
      }
    ],
    "request_id": "req_abc123",
    "timestamp": "2026-07-06T12:00:00Z"
  }
}
```

### Field Meanings

| Field              | Required | Description                        |
| ------------------ | -------- | ---------------------------------- |
| `error.code`       | ✅       | Machine-readable error code        |
| `error.message`    | ✅       | Human-readable error summary       |
| `error.details`    | ⚠️       | Per-field or per-issue details     |
| `error.request_id` | ✅       | Correlation ID for debugging       |
| `error.timestamp`  | ✅       | When the error occurred (ISO 8601) |

---

## Canonical Error Codes

| Code                  | HTTP Status | Meaning                         |
| --------------------- | ----------- | ------------------------------- |
| `VALIDATION_ERROR`    | 422         | Request body failed validation  |
| `NOT_FOUND`           | 404         | Resource does not exist         |
| `UNAUTHORIZED`        | 401         | Missing or invalid credentials  |
| `FORBIDDEN`           | 403         | Authenticated but not permitted |
| `RATE_LIMITED`        | 429         | Too many requests               |
| `CONFLICT`            | 409         | Resource state conflict         |
| `INTERNAL_ERROR`      | 500         | Unexpected server error         |
| `SERVICE_UNAVAILABLE` | 503         | Temporary outage or maintenance |
| `BAD_REQUEST`         | 400         | Malformed request syntax        |
| `DEPENDENCY_FAILED`   | 502         | Upstream service failed         |

---

## Error by Category

### Validation Errors (422)

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "3 validation errors found",
    "details": [
      { "field": "email", "issue": "is required", "code": "REQUIRED" },
      { "field": "age", "issue": "must be at least 18", "code": "MIN_VALUE" },
      {
        "field": "role",
        "issue": "must be one of: admin, user, viewer",
        "code": "INVALID_ENUM"
      }
    ]
  }
}
```

### Business Rule Violations (409)

```json
{
  "error": {
    "code": "CONFLICT",
    "message": "Order cannot be cancelled after shipment",
    "details": [
      {
        "field": "status",
        "issue": "order is already in 'shipped' state",
        "code": "INVALID_STATE"
      }
    ]
  }
}
```

### Rate Limiting (429)

```json
{
  "error": {
    "code": "RATE_LIMITED",
    "message": "Rate limit exceeded. Try again in 30 seconds."
  }
}
```

**Headers**: `X-RateLimit-Limit: 1000`, `X-RateLimit-Remaining: 0`, `X-RateLimit-Reset: 1700000000`, `Retry-After: 30`

---

## Error Logging

Every error should be logged server-side with:

- `request_id` for correlation
- `user_id` if authenticated
- Stack trace (server-side only, never in response)
- Request path and method
- Response status code and error code

---

## Error Handling in the API Layer

```typescript
// Global error handler middleware
app.use((err, req, res, next) => {
  const requestId = req.headers["x-request-id"] || crypto.randomUUID();

  if (err instanceof ValidationError) {
    return res.status(422).json({
      error: {
        code: "VALIDATION_ERROR",
        message: "Validation failed",
        details: err.details,
        request_id: requestId,
        timestamp: new Date().toISOString(),
      },
    });
  }

  if (err instanceof NotFoundError) {
    return res.status(404).json({
      error: {
        code: "NOT_FOUND",
        message: err.message,
        request_id: requestId,
        timestamp: new Date().toISOString(),
      },
    });
  }

  // Unexpected error — log and return generic message
  console.error(`[${requestId}] Unhandled error:`, err);
  return res.status(500).json({
    error: {
      code: "INTERNAL_ERROR",
      message: "An unexpected error occurred",
      request_id: requestId,
      timestamp: new Date().toISOString(),
    },
  });
});
```

---

## Related Knowledge

- `knowledge/api/rest-conventions.md`
- `standards/models/architecture/aes-api.md` — AES-API spec
