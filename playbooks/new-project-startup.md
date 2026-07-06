# Playbook: New Project Startup

**Use when**: Starting a brand new project from scratch

---

## Steps

### 1. Determine ASF Tier

- **Solo**: Personal project, CLI tool, experiment
- **Small Team**: 2-3 developers, internal tool, MVP
- **Standard**: 3-8 developers, SaaS, web app
- **Full**: Enterprise, regulated, 8+ developers

### 2. Bootstrap Project Structure

```bash
# Using ASF's bootstrap tool
tools/init-project.sh my-project-name [tier]
```

### 3. Set Up Repository

- Initialize git
- Add `.github/copilot-instructions.md` from ASF
- Configure branch protection (main requires PR + CI)

### 4. Run Discovery (1-3 days)

- Identify stakeholders
- Conduct interviews
- Document: problem statement, business objectives, constraints
- **Output**: Discovery Report → Gate 1

### 5. Write PRD (2-5 days)

- Define personas and user stories
- Write functional and non-functional requirements
- Define acceptance criteria
- **Output**: PRD → Gate 2

### 6. Design Architecture (2-5 days)

- Design system context and container architecture
- Select technology stack
- Document ADRs
- **Output**: Architecture Document → Gate 3

### 7. Design Database & API (2-3 days)

- Define entities, tables, indexes
- Design API endpoints and schemas
- **Output**: DB Design + API Spec → Gates 4+5

### 8. Plan Implementation (1-2 days)

- Break work into tasks and phases
- Estimate effort
- **Output**: Implementation Plan → Gate 7

### 9. Implement (varies)

- Follow implementation plan
- Write tests alongside code
- Complete code reviews

### 10. QA & Deploy

- Execute test plan
- Fix defects
- Deploy to production
- **Output**: QA Report → Gate 8, Deployment → Gate 9

---

## Expected Timeline

| Project Size      | Discovery | PRD     | Design    | Implement  | QA + Deploy | Total      |
| ----------------- | --------- | ------- | --------- | ---------- | ----------- | ---------- |
| Small (Solo)      | 1 day     | 1 day   | 1 day     | 2-5 days   | 1 day       | 1-2 weeks  |
| Medium (Standard) | 3 days    | 5 days  | 5 days    | 2-4 weeks  | 1 week      | 4-8 weeks  |
| Large (Full)      | 1-2 weeks | 2 weeks | 2-3 weeks | 2-3 months | 2-3 weeks   | 3-5 months |

---

## Common Pitfalls

- **Skipping PRD** — "I know what to build." Write it down anyway. The act of writing reveals gaps.
- **Over-architecting** — Use the fast-path for prototypes. Don't design a distributed system for a blog.
- **No quality gates** — Every skipped gate increases risk of late discovery of issues.
- **Underestimating QA** — Testing always takes longer than expected. Plan for it.
