# Secrets Management

---

## Golden Rule

**Never store secrets in:**

- Source code
- Environment files checked into version control
- Configuration files in the repository
- Logs or error messages

---

## Secrets Classification

| Level     | Examples                                                 | Storage                      | Access                   |
| --------- | -------------------------------------------------------- | ---------------------------- | ------------------------ |
| Critical  | Database passwords, encryption keys, cloud provider keys | Vault / Cloud secret manager | Operations team only     |
| Sensitive | API keys (third-party), OAuth client secrets             | Vault / Cloud secret manager | Development + Operations |
| Internal  | Feature flags, internal service URLs                     | Environment variables        | All team members         |
| Public    | Public API keys (e.g., Maps SDK)                         | Codebase, client-side        | Public                   |

---

## Storage Solutions

| Tool                | Best For                              | Notes                            |
| ------------------- | ------------------------------------- | -------------------------------- |
| HashiCorp Vault     | Enterprise, dynamic secrets           | Self-hosted or HCP Cloud         |
| AWS Secrets Manager | AWS-native applications               | Automatic rotation               |
| AWS Parameter Store | AWS-native, lower budget              | Free tier, less features         |
| GCP Secret Manager  | GCP-native applications               | Versioned secrets                |
| Azure Key Vault     | Azure-native applications             | Hardware security module support |
| 1Password CLI       | Small teams, developer tooling        | Simple, familiar UX              |
| Doppler             | Platform-agnostic, developer-friendly | Environment-level sync           |

---

## Secret Rotation

| Secret Type          | Rotation Frequency            | Method                                  |
| -------------------- | ----------------------------- | --------------------------------------- |
| Database passwords   | Every 90 days                 | Auto-rotate in cloud secret manager     |
| API keys             | Every 90-180 days             | Generate new, deprecate old, remove old |
| JWT signing keys     | Every 30-90 days              | Key rotation with grace period          |
| SSL/TLS certificates | Every 90 days (Let's Encrypt) | Automated via cert-manager / ACME       |
| SSH keys             | Every 180 days                | Replace and remove old keys             |

---

## Implementation Checklist

- [ ] No secrets in `env.example` or `.env` files checked into git
- [ ] Use `.gitignore` for all environment files
- [ ] Secrets are injected at runtime (not build time)
- [ ] Secret access is audited (who accessed which secret when)
- [ ] All secrets have an owner and rotation schedule
- [ ] Local development uses separate, low-privilege credentials
- [ ] CI/CD pipeline uses short-lived credentials (OIDC, not static keys)
- [ ] Secrets are encrypted at rest and in transit

---

## Related Knowledge

- `knowledge/security/owasp-top-10.md`
- `standards/models/operations/aes-deploy.md` — AES-DEPLOY spec
