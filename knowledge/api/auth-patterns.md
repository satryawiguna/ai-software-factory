# API Authentication & Authorization Patterns

---

## Authentication Methods

### JWT (JSON Web Tokens)

**Best for**: Stateless API authentication, mobile apps, SPA backends

```yaml
Structure:
  Header: { alg: "RS256", typ: "JWT" }
  Payload: { sub: "user_123", roles: ["admin"], exp: 1700000000 }
  Signature: [signed with RS256 private key]
```

**Best Practices**:

- Use RS256 (asymmetric) not HS256 (symmetric) — clients can verify without sharing secrets
- Short expiration: 15-60 minutes for access tokens
- Use refresh tokens for long-lived sessions
- Include minimal claims: `sub`, `roles`, `exp`, `iat`
- Never include sensitive data (passwords, PII) in the payload (it's base64, not encrypted)

### OAuth 2.0

**Best for**: Third-party integrations, delegated authorization

| Flow                       | Use Case                              |
| -------------------------- | ------------------------------------- |
| Authorization Code + PKCE  | Server-side web apps, mobile apps     |
| Client Credentials         | Machine-to-machine (server-to-server) |
| Device Authorization Grant | CLI tools, IoT devices                |

**Best Practices**:

- Always use PKCE for public clients (SPAs, mobile)
- Use short-lived access tokens (1 hour) and long-lived refresh tokens (30 days)
- Rotate refresh tokens on use
- Use scopes for fine-grained permissions: `read:orders`, `write:orders`

### API Keys

**Best for**: Service-to-service communication, third-party developer portals

**Best Practices**:

- Generate keys with enough entropy (at least 32 bytes, base64 encoded)
- Store keys as hashes (bcrypt or SHA-256) — never store raw keys
- Allow key rotation — support multiple active keys per client
- Rate limit per key

---

## Authorization Models

### RBAC (Role-Based Access Control)

Users have roles. Roles have permissions. Users inherit permissions through their roles.

```yaml
User:   Alice → Role: "admin"
Role:   admin → Permissions: ["user:read", "user:write", "order:read", "order:write"]
Check:  Alice can write users? → Yes (via admin role)
```

**Best for**: Simple to moderate access control needs

### ABAC (Attribute-Based Access Control)

Access decisions based on user attributes, resource attributes, and environment attributes.

```yaml
Policy: Allow read if user.region == resource.region AND user.role == "support"
Check:  Alice (region=EU, role=support) can read Order (region=EU)? → Yes
Check:  Alice (region=EU, role=support) can read Order (region=US)? → No
```

**Best for**: Fine-grained, context-aware access control (multi-tenant, regulatory)

---

## Common Patterns

### Token Validation Middleware

```typescript
async function authMiddleware(req, res, next) {
  const token = req.headers.authorization?.replace("Bearer ", "");
  if (!token)
    return res
      .status(401)
      .json({ error: { code: "UNAUTHORIZED", message: "Missing token" } });

  try {
    const decoded = await jwt.verify(token, publicKey, {
      algorithms: ["RS256"],
    });
    req.user = decoded;
    next();
  } catch (err) {
    return res
      .status(401)
      .json({
        error: { code: "UNAUTHORIZED", message: "Invalid or expired token" },
      });
  }
}
```

### Role Check Middleware

```typescript
function requireRole(...roles) {
  return (req, res, next) => {
    if (!req.user?.roles?.some((r) => roles.includes(r))) {
      return res
        .status(403)
        .json({
          error: { code: "FORBIDDEN", message: "Insufficient permissions" },
        });
    }
    next();
  };
}

// Usage
router.delete("/users/:id", requireRole("admin"), deleteUser);
```

---

## Security Considerations

| Concern              | Mitigation                                                  |
| -------------------- | ----------------------------------------------------------- |
| Token theft          | Short TTL, refresh token rotation, bind tokens to client IP |
| CSRF                 | SameSite cookies, CSRF tokens for cookie-based auth         |
| Credential stuffing  | Rate limiting, CAPTCHA, account lockout after N failures    |
| Privilege escalation | Server-side authorization checks on every request           |
| Token leakage        | Never log tokens, use HTTPS-only, HttpOnly cookies for web  |

---

## Related Knowledge

- `knowledge/security/auth-strategies.md`
- `knowledge/security/secure-coding-practices.md`
- `standards/models/architecture/aes-api.md` — AES-API spec
