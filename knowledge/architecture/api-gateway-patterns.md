# API Gateway Patterns

---

## Core Concept

An API Gateway is a single entry point that routes requests to appropriate backend services. It handles cross-cutting concerns so individual services don't have to.

---

## Gateway Patterns

### 1. Reverse Proxy (Simple)

- Routes requests based on path: `/api/users/*` → User Service
- SSL termination
- Load balancing
- **Tools**: Nginx, Traefik, Caddy, HAProxy

### 2. API Gateway (Full)

Everything in Reverse Proxy plus:

- Rate limiting per client/endpoint
- Authentication token validation
- Request/response transformation
- API version routing
- **Tools**: Kong, AWS API Gateway, Apigee, Zuul

### 3. Backend for Frontend (BFF)

- Separate gateway per client type
- Mobile BFF: optimized payloads (smaller, fewer round-trips)
- Web BFF: standard payloads, may include SSR data
- Third-party BFF: stricter auth, rate limiting, audit logging
- **Why**: Different clients need different data shapes and performance characteristics

### 4. Service Mesh (Sidecar Proxy)

- Transparent sidecar proxy per service instance
- Handles service-to-service communication
- Provides: mutual TLS, retries, circuit breaking, traffic splitting
- **Tools**: Istio, Linkerd, Consul Connect

---

## Cross-Cutting Concerns

### Rate Limiting

| Strategy       | Description                     | Use Case                 |
| -------------- | ------------------------------- | ------------------------ |
| Token Bucket   | Fixed rate with burst allowance | Most common              |
| Sliding Window | Time-based, e.g., 1000 req/hr   | API key-based limits     |
| Concurrent     | Max in-flight requests          | Resource-heavy endpoints |

### Authentication

- Validate JWT tokens at the gateway (no need for every service to validate)
- Extract user context and pass to downstream services via headers
- OAuth 2.0 token introspection for opaque tokens

### Caching

- Cache GET responses at the gateway
- Cache invalidation via cache-control headers
- Consider: Redis, CDN caching (CloudFront, Cloudflare, Fastly)

### Request Aggregation

- Gateway can compose responses from multiple services
- Reduces client chattiness
- Example: `/order/123` aggregates Order Service + Payment Service + Shipping Service

---

## Security at the Gateway

- **Authentication**: Validate tokens before forwarding
- **IP Whitelisting**: Restrict access to known IPs for admin endpoints
- **WAF**: Web Application Firewall for common attack patterns
- **Request Validation**: Schema validation before forwarding
- **CORS**: Configure per origin, not wildcard

---

## When to Use Each Pattern

| Pattern              | When to Use                                                                           |
| -------------------- | ------------------------------------------------------------------------------------- |
| Simple Reverse Proxy | Single service, or simple routing only                                                |
| Full API Gateway     | Multiple services, need rate limiting, auth, transformation                           |
| BFF                  | Multiple client types (mobile + web + third-party) with different needs               |
| Service Mesh         | Microservices with service-to-service communication concerns (mTLS, retries, tracing) |

---

## Anti-Patterns

- **Gateway is a monolith** — don't put business logic in the gateway
- **Too many round-trips** — if clients call the gateway for every field, use BFF or aggregation
- **Single point of failure** — always deploy at least 2 instances behind a load balancer
- **No circuit breaking** — if a downstream service fails, the gateway should fail fast

---

## Related Knowledge

- `knowledge/architecture/microservices.md`
- `knowledge/api/rest-conventions.md`
- `knowledge/security/auth-strategies.md`
