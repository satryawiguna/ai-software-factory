# Authentication & Authorization Strategies

---

## Authentication Strategy Selection

| Strategy                  | When to Use                             | Security Level |
| ------------------------- | --------------------------------------- | -------------- |
| Email + Password + MFA    | General purpose web apps                | High           |
| OAuth 2.0 / Social Login  | Consumer apps, reducing friction        | Medium-High    |
| SAML / SSO                | Enterprise apps, corporate environments | High           |
| Magic Link / Passwordless | Consumer apps, reducing friction        | Medium         |
| API Keys                  | Machine-to-machine, developer APIs      | Medium         |
| WebAuthn / Passkeys       | High-security apps, modern UX           | Very High      |

---

## Password Policies

| Requirement       | Minimum                                     | Recommended                    |
| ----------------- | ------------------------------------------- | ------------------------------ |
| Length            | 8 characters                                | 12-16 characters               |
| Complexity        | Not required (length > complexity)          | Mixed case + digits            |
| Hash algorithm    | bcrypt                                      | bcrypt (cost ≥ 12) or Argon2id |
| MFA               | Optional for standard                       | Required for admin             |
| Password rotation | Not recommended (encourages weak passwords) | Only on compromise             |
| Lockout           | 5 attempts, 15 min lockout                  | After 5 attempts               |

---

## Session Management

### JWT-based Sessions

- Access token: 15-60 min (RS256 signed)
- Refresh token: 7-30 days (opaque, stored in DB)
- Rotate refresh tokens on use (prevents token stealing)

### Cookie-based Sessions

- `httpOnly`: prevents XSS from reading the cookie
- `secure`: only sent over HTTPS
- `sameSite: 'lax'` or `'strict'`: prevents CSRF
- Session ID stored in server-side store (Redis)
- Session timeout: 24 hours inactivity

---

## Authorization Models Comparison

| Model     | Granularity        | Complexity | Best For                                            |
| --------- | ------------------ | ---------- | --------------------------------------------------- |
| **RBAC**  | Role-level         | Low        | Most applications                                   |
| **ABAC**  | Attribute-level    | High       | Multi-tenant, regulated                             |
| **ReBAC** | Relationship-level | High       | Social networks, permissions based on relationships |
| **ACL**   | Resource-level     | Medium     | Small systems, legacy                               |

**Recommendation**: Start with RBAC. Move to ABAC when RBAC becomes insufficient (typically when you need: "managers can edit reports in their region").

---

## Multi-Tenancy Security

| Isolation Model                         | Security | Complexity          |
| --------------------------------------- | -------- | ------------------- |
| Separate databases per tenant           | High     | High (ops overhead) |
| Separate schemas per tenant             | High     | Medium              |
| Shared database with RLS                | Medium   | Low                 |
| Shared database with `tenant_id` column | Low      | Lowest              |

**Recommendation**: Shared database with Row-Level Security (RLS) for most SaaS apps. Separate databases for regulated industries.

### PostgreSQL RLS Example

```sql
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders FORCE ROW LEVEL SECURITY;

CREATE POLICY tenant_isolation ON orders
  USING (tenant_id = current_setting('app.tenant_id')::UUID);
```

---

## Related Knowledge

- `knowledge/security/owasp-top-10.md`
- `knowledge/security/secure-coding-practices.md`
- `knowledge/api/auth-patterns.md`
