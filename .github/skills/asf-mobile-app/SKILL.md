---
name: asf-mobile-app
description: "Optimized ASF workflow for mobile app projects. Focuses on UI/Frontend when backend API already exists. Use when building a mobile app against an existing API."
---

# ASF Mobile App Workflow

## When to Use

- Building a native iOS/Android app
- Building a React Native or Flutter app
- Building against an existing backend API

## What's Different

- **Skip**: Architecture (use existing API contract), Database Design (backend concern)
- **Focus**: PRD (mobile-specific), UI/UX, Frontend Planning
- **Simplify**: UX + Frontend Lead only (backend is provided)

## Procedure

### Phase 1: Mobile Discovery

1. Define mobile-specific user needs
2. Identify device constraints (offline, camera, GPS, etc.)
3. Review existing API contracts
4. **Output**: Mobile PRD → Gate 2

### Phase 2: UI/UX Design

1. Design mobile-specific user flows
2. Design screens with mobile patterns (gestures, bottom nav, etc.)
3. Define states (loading, empty, error, offline)
4. Define design tokens (mobile-specific spacing, typography)
5. **Output**: UI/UX Specification → Gate 6

### Phase 3: Frontend Planning

1. Define component hierarchy
2. Plan state management and data fetching
3. Plan offline/caching strategy
4. **Output**: Implementation Plan → Gate 7

### Phase 4: Implementation & QA

1. Implement screens and components
2. Integrate with backend API
3. Test on real devices (multiple screen sizes)
4. **Output**: Working App + QA Report → Gate 8

### Phase 5: Deployment

1. Submit to App Store / Play Store
2. Set up crash reporting and analytics
3. Plan release versions
4. **Output**: Deployment Guide → Gate 9

## Quality Gates

- Gate 2 — PRD Review
- Gate 6 — UI/UX Review
- Gate 7 — Implementation Review
- Gate 8 — QA Review
- Gate 9 — Deployment Review
