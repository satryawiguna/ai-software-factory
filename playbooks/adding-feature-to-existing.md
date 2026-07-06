# Playbook: Adding a Feature to an Existing ASF Project

**Use when**: Adding a new feature to a project that already follows ASF

---

## Steps

### 1. Discovery (Lightweight)

- Review existing PRD for scope boundaries
- Identify stakeholders for this specific feature
- Document feature request in 1-2 paragraphs
- **Output**: Feature Brief (not a full Discovery Report)

### 2. Update PRD

- Add new user stories and requirements
- Update scope (in-scope / out-of-scope)
- Add new personas if needed
- Add new risks
- Version bump: MINOR increment
- **Output**: Updated PRD → Gate 2 (lightweight review)

### 3. Update Architecture (if needed)

- If the feature introduces new system boundaries, integrations, or technologies
- Update relevant sections of the Architecture Document
- Add new ADRs if needed
- Version bump: MINOR increment
- **Output**: Updated Architecture → Gate 3 (focused review)

### 4. Update Downstream Artifacts

- Update Database Design (new tables/columns) → Gate 4
- Update API Specification (new endpoints) → Gate 5
- Update UI/UX Specification (new screens/flows) → Gate 6
- Update Implementation Plan → Gate 7

### 5. Implement

- Follow updated implementation plan
- Write tests for new functionality
- Ensure existing tests still pass

### 6. QA & Deploy

- Focus QA on new feature + regression testing
- Update Deployment Guide if infrastructure changes
- Deploy

---

## Key Differences from New Project

| Aspect       | New Project               | Adding Feature             |
| ------------ | ------------------------- | -------------------------- |
| Discovery    | Full stakeholder analysis | Feature brief only         |
| PRD          | Complete PRD              | PRD update (diff)          |
| Architecture | Full architecture design  | Targeted updates           |
| QA           | Full test plan            | Feature tests + regression |
| Timeline     | Weeks to months           | Days to 2 weeks            |

---

## When to Restart from Scratch vs. Add

**Add a feature when**:

- The feature is within the existing product scope
- No new system boundaries are introduced
- No new technology stack decisions

**Restart discovery/architecture when**:

- The feature fundamentally changes the product direction
- A new major integration or external system is added
- Performance or scalability requirements change significantly
