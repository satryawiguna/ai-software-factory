---
asf_artifact:
  name: "[Project Name] — UI/UX Specification"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-UI v1.0.0"
  owner: "UX Designer"
  reviewers:
    - "Product Manager"
    - "Frontend Lead"
  consumers:
    - "Frontend Lead"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "PRD (AES-PRD)"
    - "Architecture Document (AES-ARCH)"
  quality_gate: "Gate 6 — UI/UX Review"
---

# [Project Name] — UI/UX Specification

## 1. User Flows

### [Flow Name]

```mermaid
flowchart LR
  A[Start] --> B[Screen 1]
  B --> C{Decision?}
  C -->|Yes| D[Screen 2]
  C -->|No| E[Screen 3]
  D --> F[End]
```

| Step | Screen   | Action        |
| ---- | -------- | ------------- |
| 1    | [Screen] | [User action] |

---

## 2. Screen / Page Catalog

### [Screen Name]

- **Purpose**: [What this screen achieves]
- **Layout**: [Regions layout]
- **Components**: [Key components]
- **States**: [Loading, empty, error, success]

---

## 3. Component Hierarchy

```
Page
├── Header
│   ├── Logo
│   └── Navigation
├── Main Content
│   ├── Sidebar
│   └── Content Area
└── Footer
```

---

## 4. Design Tokens

**Colors**: `primary: #...`, `secondary: #...`, `background: #...`

**Typography**: `font-family: ...`, `sizes: ...`

**Spacing**: Base unit 8px

**Border Radius**: `sm: 4px`, `md: 8px`, `lg: 12px`

**Breakpoints**: `sm: 640px`, `md: 1024px`, `lg: 1280px`

---

## 5. Accessibility

**WCAG Target**: Level AA

**Keyboard Navigation**: [Tab order, focus indicators]

**Screen Reader**: [ARIA labels, roles]

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
