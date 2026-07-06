# Secure Coding Practices

---

## Input Validation

**Rule**: Never trust user input. Validate everything server-side.

```typescript
// Server-side validation (regardless of client-side validation)
function createUser(input: CreateUserDTO) {
  if (!input.email || !isValidEmail(input.email)) {
    throw new ValidationError("email", "must be a valid email address");
  }
  if (!input.password || input.password.length < 12) {
    throw new ValidationError("password", "must be at least 12 characters");
  }
  // ...
}
```

### Validation Rules

| Data Type | Rule                                         |
| --------- | -------------------------------------------- |
| Email     | Valid format, no injection characters        |
| URL       | Valid protocol (https only), no internal IPs |
| IDs       | UUID format, no SQL injection                |
| Text      | Limit length, strip dangerous characters     |
| Numbers   | Range check, type check                      |
| Enums     | Must match allowed values                    |

---

## SQL Injection Prevention

**Always** use parameterized queries:

```typescript
// ✅ SAFE
const result = await db.query("SELECT * FROM users WHERE id = $1", [userId]);

// ❌ DANGEROUS
const result = await db.query(`SELECT * FROM users WHERE id = '${userId}'`);
```

**Additional measures**:

- Use an ORM that prevents SQL injection (Prisma, TypeORM, Sequelize)
- Restrict database user permissions (no DROP TABLE, no CREATE DATABASE)
- Use database roles with least privilege principle

---

## XSS Prevention

```typescript
// React: automatic escaping (safe by default)
// ❌ dangerouslySetInnerHTML — avoid unless absolutely necessary

// Express: escape output
import { escape } from "html-escaper";
res.send(`<h1>${escape(userInput)}</h1>`);

// Content Security Policy header
res.setHeader(
  "Content-Security-Policy",
  "default-src 'self'; script-src 'self'",
);
```

---

## CSRF Prevention

```typescript
// For cookie-based auth: use SameSite cookies
app.use(
  session({
    cookie: {
      sameSite: "strict", // or 'lax'
      httpOnly: true,
      secure: true,
    },
  }),
);

// For API-based auth: use custom headers (JWT in Authorization header)
// CSRF attacks cannot set custom headers cross-origin
```

---

## File Upload Security

```typescript
const allowedTypes = ["image/jpeg", "image/png", "image/webp"];
const maxSize = 5 * 1024 * 1024; // 5MB

function validateUpload(file) {
  if (!allowedTypes.includes(file.mimetype))
    throw new Error("Invalid file type");
  if (file.size > maxSize) throw new Error("File too large");
  // Validate file content (not just extension/mimetype)
  // Store outside web root with random filenames
  // Scan for malware
}
```

---

## Error Handling

```typescript
// ❌ Never expose internals
try {
  // ...
} catch (err) {
  res.status(500).json({
    error: { message: err.message, stack: err.stack }, // Exposes internals!
  });
}

// ✅ Safe error handling
try {
  // ...
} catch (err) {
  console.error(`[req-${requestId}] Unexpected error:`, err);
  res.status(500).json({
    error: {
      code: "INTERNAL_ERROR",
      message: "An unexpected error occurred",
      request_id: requestId,
    },
  });
}
```

---

## Logging Security

- Never log passwords, tokens, API keys, or PII
- Use structured logging for automated analysis
- Include correlation IDs for tracing (not session tokens)
- Mask sensitive fields: `"password": "***"`, `"ssn": "***-**-1234"`

---

## Related Knowledge

- `knowledge/security/owasp-top-10.md`
- `knowledge/security/auth-strategies.md`
- `knowledge/security/secrets-management.md`
