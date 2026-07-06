# OWASP Top 10 — ASF Mitigations

---

## A01: Broken Access Control

**Risk**: Users can access resources they shouldn't.

**Mitigations**:

- Server-side authorization on EVERY request (never trust client-side checks alone)
- Deny by default — only whitelist what's explicitly allowed
- Use RBAC or ABAC with consistent enforcement
- Log all denied access attempts
- Test for horizontal privilege escalation (User A accessing User B's data)

---

## A02: Cryptographic Failures

**Risk**: Sensitive data exposed due to weak or missing encryption.

**Mitigations**:

- Encrypt data at rest (AES-256 for database, S3 server-side encryption)
- Encrypt data in transit (TLS 1.3 minimum, disable TLS 1.0/1.1)
- Hash passwords with bcrypt (cost factor ≥ 12) or Argon2id
- Never store secrets in code — use environment variables or vaults
- Use strong, modern algorithms (don't roll your own crypto)

---

## A03: Injection

**Risk**: SQL, NoSQL, OS, or LDAP injection attacks.

**Mitigations**:

- Use parameterized queries / prepared statements (NEVER string concatenation for SQL)
- Use an ORM that handles parameterization (Prisma, TypeORM, Sequelize)
- Validate and sanitize all user input server-side
- Use `$1`, `$2` placeholders (PostgreSQL) or `?` (MySQL) — never interpolate values
- Escape output in HTML templates (prevent XSS)

```sql
-- BAD: String interpolation
const query = `SELECT * FROM users WHERE id = '${userId}'`;

-- GOOD: Parameterized query
const query = 'SELECT * FROM users WHERE id = $1';
```

---

## A04: Insecure Design

**Risk**: Design flaws that lead to security vulnerabilities.

**Mitigations**:

- Follow ASF's Security by Design principle (Principle #6)
- Include security review in Gate 3 (Architecture) and Gate 9 (Deployment)
- Threat model early — identify attack vectors before implementing
- Rate limit endpoints to prevent abuse
- Implement proper error handling (never expose stack traces)
- Use security-focused code reviews

---

## A05: Security Misconfiguration

**Risk**: Defaults, unnecessary features, or misconfigured permissions.

**Mitigations**:

- Disable default accounts and change default credentials
- Remove unnecessary services and features
- Use Infrastructure as Code (Terraform, Pulumi) for consistent config
- Apply security patches regularly
- Use CSP (Content Security Policy) headers
- Enable CORS restrictively (never `Access-Control-Allow-Origin: *`)

---

## A06: Vulnerable & Outdated Components

**Risk**: Using libraries/components with known vulnerabilities.

**Mitigations**:

- Run dependency scanning in CI (Snyk, Dependabot, npm audit)
- Pin dependency versions in lockfiles
- Update dependencies regularly (at least monthly)
- Monitor CVE databases for critical vulnerabilities
- Remove unused dependencies

---

## A07: Identification & Authentication Failures

**Risk**: Weak authentication allowing account takeover.

**Mitigations**:

- Enforce strong password policies (min 12 chars, complexity)
- Support MFA for all users
- Implement account lockout after N failed attempts (e.g., 5 attempts, 15 min lockout)
- Use short-lived sessions with rotation
- Never expose session tokens in URLs
- Implement secure password reset flows (time-limited tokens)

---

## A08: Software & Data Integrity Failures

**Risk**: Unverified updates or CI/CD pipeline compromises.

**Mitigations**:

- Sign build artifacts and verify signatures on deployment
- Use software bill of materials (SBOM) for dependencies
- Verify integrity of third-party packages (checksums, signatures)
- Secure CI/CD pipelines (review access, audit changes)
- Sign commits with GPG or SSH keys

---

## A09: Security Logging & Monitoring Failures

**Risk**: Inability to detect or respond to security incidents.

**Mitigations**:

- Log all security-relevant events (logins, access denials, permission changes)
- Use structured logging (JSON) for machine parsing
- Implement centralized log aggregation
- Set up alerts for suspicious patterns (multiple failed logins, unusual geolocation)
- Retain logs per compliance requirements (minimum 90 days, 1 year recommended)

---

## A10: Server-Side Request Forgery (SSRF)

**Risk**: Attacker tricks the server into making requests to internal resources.

**Mitigations**:

- Validate and sanitize all URLs provided by users
- Maintain a whitelist of allowed external domains
- Use network segmentation — isolate internal services from public-facing apps
- Never forward raw responses from SSRF requests to the client
- Use URL parsers that prevent protocol smuggling

---

## Related Knowledge

- `knowledge/security/auth-strategies.md`
- `knowledge/security/secure-coding-practices.md`
- `knowledge/security/secrets-management.md`
