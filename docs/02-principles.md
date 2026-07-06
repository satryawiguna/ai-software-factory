# docs/02-principles.md

# Engineering Principles

These principles define every decision made within AI Software Factory.

---

## 1. PRD First

No implementation begins before a complete Product Requirements Document has been reviewed.

Deliverables:

- Business goals
- User personas
- User stories
- Functional requirements
- Non-functional requirements
- Acceptance criteria

---

## 2. Architecture Before Code

System architecture must be defined before implementation.

Architecture includes:

- Components
- Services
- Boundaries
- Deployment
- Integrations
- Technology decisions

---

## 3. API First

Interfaces are designed before services are implemented.

Benefits:

- Parallel frontend/backend development
- Clear contracts
- Better testing
- Reduced rework

---

## 4. AI First Draft

AI generates the first version of every engineering artifact.

Examples:

- PRDs
- Architecture
- Database design
- API specifications
- Test plans
- Documentation

---

## 5. Human Verification

AI accelerates engineering.

Humans approve engineering.

Every critical artifact must be reviewed before implementation.

---

## 6. Security by Design

Security is integrated throughout the lifecycle.

Consider:

- Authentication
- Authorization
- Encryption
- Secrets
- Input validation
- OWASP guidance
- Audit logging

---

## 7. Performance by Design

Performance is considered from the beginning.

Examples:

- Caching
- Database indexing
- API pagination
- Background processing
- CDN usage
- Lazy loading

---

## 8. Quality Gates

Every phase ends with a formal review before work continues.

No artifact advances automatically.

---

## 9. Documentation as Code

Documentation evolves with the project.

All engineering documents should be version-controlled.

---

## 10. Reusable Knowledge

Knowledge should become reusable assets.

Examples:

- Architecture patterns
- Authentication flows
- API templates
- Database patterns
- Security checklists

---

## 11. Vendor Agnostic

ASF should work with:

- ChatGPT
- GitHub Copilot
- Claude Code
- Gemini
- Cursor
- Future AI tools

Changing AI providers should not require changing the engineering methodology.

---

## 12. Continuous Improvement

Every completed project should improve ASF itself.

Lessons learned should be captured in the knowledge base for future reuse.
