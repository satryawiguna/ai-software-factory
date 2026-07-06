# Workflow 06: UX Design

**Lifecycle Phase**: 6 of 12
**Owner**: UX Designer
**Quality Gate**: Gate 6 — UI/UX Review

---

## Purpose

Design intuitive, accessible, and consistent user experiences by translating PRD requirements and personas into detailed UI/UX specifications.

---

## Inputs

| Input                 | Source             |
| --------------------- | ------------------ |
| PRD                   | Product Manager    |
| Architecture Document | Solution Architect |

---

## Steps

### Step 1: Review PRD & Architecture

- Understand user personas, stories, and requirements
- Review architecture for technical constraints affecting UI
- Identify key user journeys

### Step 2: Design User Flows

- Map step-by-step flows for each key journey
- Include decision points and branches
- Cover happy path, error path, and edge cases
- Create flow diagrams (Mermaid)

### Step 3: Define Screen Catalog

- List all screens/pages with purpose
- Define layout regions per screen
- Map components to each screen

### Step 4: Design Component Hierarchy

- Define component tree (parent/child relationships)
- Identify reusable components
- Document component responsibilities

### Step 5: Specify All States

- For each component: loading, empty, error, success, edge cases
- For each screen: default state, all possible states

### Step 6: Define Design Tokens

- Colors (primary, secondary, accent, background, text, error, success)
- Typography (font family, weights, sizes, line heights)
- Spacing (base unit, common values)
- Shadows, border radius, breakpoints

### Step 7: Document Accessibility

- WCAG target level (AA minimum)
- Keyboard navigation patterns
- Screen reader support (ARIA labels, roles)
- Color contrast requirements

### Step 8: Plan Responsive Behavior

- Define breakpoints
- Describe layout adaptation at each breakpoint
- Content prioritization for smaller screens

### Step 9: Design Validation & Error Patterns

- Inline vs. submit validation
- Error message placement and tone
- Success feedback (toasts, confirmation messages)

### Step 10: Produce UI/UX Specification

- Compile into UI/UX Specification following `templates/UI-Specification.md`
- Submit for Gate 6 — UI/UX Review

---

## Outputs

| Output              | Format   | Destination                |
| ------------------- | -------- | -------------------------- |
| UI/UX Specification | Markdown | `docs/ui-specification.md` |

---

## Quality Gate: Gate 6 — UI/UX Review

**Reviewer**: Product Manager, Frontend Lead

**Checklist**: `checklists/ui-ux-review.md`

**Key Criteria**:

- User flows cover key journeys
- Loading, empty, error, success states defined
- Design tokens are precise
- WCAG AA accessibility addressed
- Responsive breakpoints defined
- Screens traceable to user stories

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to Frontend Lead
