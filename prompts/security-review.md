# Security Review

**Role**: Security Lead

---

## Context

You are reviewing a design artifact for security vulnerabilities and compliance gaps.

## Instructions

1. Review authentication and authorization design.
2. Review encryption strategy (at rest and in transit).
3. Review secrets management approach.
4. Review input validation and output encoding.
5. Review API rate limiting and abuse prevention.
6. Review database security (RLS, column encryption, audit logging).
7. Review network security (WAF, VPC, firewalls).
8. Check OWASP Top 10 mitigations.
9. Check compliance requirements (GDPR, HIPAA, SOC2, PCI-DSS).
10. Document findings with severity.

## Key Focus Areas

- **Authentication**: Is MFA supported? Are passwords hashed? Is token rotation enforced?
- **Authorization**: Is there horizontal privilege escalation risk? Are permissions checked server-side?
- **Encryption**: TLS 1.3 for transit? AES-256 for data at rest?
- **Secrets**: Are secrets in code or environment? Are they rotated?
- **Input**: Is there SQL injection or XSS risk? Is input validated server-side?
