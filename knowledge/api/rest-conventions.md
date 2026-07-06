# REST API Conventions

---

## Resource Naming

| Convention       | Example                               | Notes                                    |
| ---------------- | ------------------------------------- | ---------------------------------------- |
| Plural nouns     | `/users`, `/orders`                   | Always plural, never `/user`             |
| Kebab-case paths | `/order-items`, `/shipping-addresses` | Never camelCase or snake_case            |
| Nested resources | `/users/{id}/orders`                  | Only for true parent-child relationships |
| Actions as verbs | `/orders/{id}/cancel`                 | Only for non-CRUD operations             |
| Version prefix   | `/v1/users`                           | URL versioning is the simplest           |

---

## HTTP Methods

| Method | Action           | Idempotent      | Safe   |
| ------ | ---------------- | --------------- | ------ |
| GET    | Read resource(s) | ✅ Yes          | ✅ Yes |
| POST   | Create resource  | ❌ No           | ❌ No  |
| PUT    | Replace resource | ✅ Yes          | ❌ No  |
| PATCH  | Partial update   | ❌ No (usually) | ❌ No  |
| DELETE | Delete resource  | ✅ Yes          | ❌ No  |

---

## Status Codes

### Success

| Code | Meaning    | When                                     |
| ---- | ---------- | ---------------------------------------- |
| 200  | OK         | GET, PUT, PATCH success                  |
| 201  | Created    | POST success — include `Location` header |
| 204  | No Content | DELETE success                           |

### Client Errors

| Code | Meaning              | When                                                |
| ---- | -------------------- | --------------------------------------------------- |
| 400  | Bad Request          | Malformed syntax, missing required fields           |
| 401  | Unauthorized         | Missing or invalid authentication                   |
| 403  | Forbidden            | Authenticated but not authorized                    |
| 404  | Not Found            | Resource does not exist                             |
| 409  | Conflict             | Business rule violation (duplicate, state conflict) |
| 422  | Unprocessable Entity | Validation failure                                  |
| 429  | Too Many Requests    | Rate limit exceeded                                 |

### Server Errors

| Code | Meaning               | When                              |
| ---- | --------------------- | --------------------------------- |
| 500  | Internal Server Error | Unhandled exception               |
| 502  | Bad Gateway           | Upstream service failed           |
| 503  | Service Unavailable   | Temporary overload or maintenance |
| 504  | Gateway Timeout       | Upstream service timed out        |

---

## Pagination

### Cursor-Based (Recommended)

**Request**: `GET /resources?cursor=eyJpZCI6MX0&limit=20`

**Response**:

```json
{
  "data": [...],
  "pagination": {
    "cursor": "eyJpZCI6MjF9",
    "has_more": true
  }
}
```

### Offset-Based (Simpler, less stable)

**Request**: `GET /resources?page=2&per_page=20`

**Response**:

```json
{
  "data": [...],
  "pagination": {
    "page": 2,
    "per_page": 20,
    "total": 150,
    "total_pages": 8
  }
}
```

---

## Filtering & Sorting

**Filtering**: `GET /resources?status=active&created_after=2026-01-01`

- Use query parameters for simple filters
- Use JSON-encoded filter objects for complex queries: `?filter={"status":"active"}`

**Sorting**: `GET /resources?sort=created_at&order=desc`

- `sort`: field name
- `order`: `asc` or `desc` (default: `asc`)
- Multi-sort: `?sort=status,-created_at` (ascending status, descending created_at)

---

## HATEOAS (Hypermedia)

For APIs with complex navigation, include links in responses:

```json
{
  "id": "123",
  "name": "John Doe",
  "_links": {
    "self": { "href": "/v1/users/123" },
    "orders": { "href": "/v1/users/123/orders" },
    "profile": { "href": "/v1/users/123/profile" }
  }
}
```

---

## API Versioning

| Strategy    | Example                                      | Pros                    | Cons                  |
| ----------- | -------------------------------------------- | ----------------------- | --------------------- |
| URL path    | `/v1/users`                                  | Explicit, easy to route | URL pollution         |
| Header      | `Accept: application/vnd.api+json;version=1` | Clean URLs              | Harder to discover    |
| Query param | `/users?version=1`                           | Simple                  | Pollutes query params |

**Recommendation**: URL path versioning for simplicity.

---

## Related Knowledge

- `standards/models/architecture/aes-api.md` — AES-API spec
- `knowledge/api/error-handling-patterns.md`
- `knowledge/api/auth-patterns.md`
