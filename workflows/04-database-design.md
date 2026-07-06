# Workflow 04: Database Design

**Lifecycle Phase**: 4 of 12
**Owner**: Database Architect
**Quality Gate**: Gate 4 — Database Review

---

## Purpose

Design a scalable, efficient data model that translates architectural requirements into concrete table structures, relationships, and access patterns.

---

## Inputs

| Input                 | Source             |
| --------------------- | ------------------ |
| Architecture Document | Solution Architect |

---

## Steps

### Step 1: Review Architecture Document

- Understand entities and relationships implied by the architecture
- Note data flow and storage requirements
- Identify query patterns and performance expectations

### Step 2: Identify Entities & Relationships

- List all entities with descriptions
- Define relationships with cardinality (1:1, 1:M, M:M) and optionality
- Create ERD using Mermaid syntax

### Step 3: Design Table Structures

- Define columns with types, constraints, and defaults
- Use UUID for primary keys (recommended)
- Define NOT NULL, UNIQUE, and DEFAULT constraints
- Add audit columns (created_at, updated_at, created_by, updated_by)

### Step 4: Define Keys

- Primary keys (UUID)
- Foreign keys with ON DELETE behavior (CASCADE, SET NULL, RESTRICT)
- Alternate keys / unique constraints for business identifiers

### Step 5: Design Index Strategy

- Identify query patterns from architecture
- Design indexes for each pattern
- Choose appropriate index types (B-tree, GIN, GiST, etc.)
- Avoid redundant indexes

### Step 6: Plan Migration Strategy

- Choose migration tool (Prisma Migrate, Alembic, Flyway, etc.)
- Define naming convention: `YYYYMMDD_HHMMSS_description.sql`
- Plan zero-downtime migration approach (expand-migrate-contract)
- Ensure all migrations are reversible

### Step 7: Document Conventions

- UUID for PKs (vs. auto-increment)
- TIMESTAMPTZ for all timestamps
- Soft delete: `deleted_at TIMESTAMPTZ NULL`
- JSON/JSONB usage guidelines

### Step 8: Produce Database Design

- Compile into Database Design following `templates/Database-Design.md`
- Submit for Gate 4 — Database Review

---

## Outputs

| Output          | Format   | Destination               |
| --------------- | -------- | ------------------------- |
| Database Design | Markdown | `docs/database-design.md` |

---

## Quality Gate: Gate 4 — Database Review

**Reviewer**: Solution Architect, Backend Lead

**Checklist**: `checklists/database-review.md`

**Key Criteria**:

- All entities, columns, keys, and indexes defined
- FKs have correct cardinality and ON DELETE behavior
- Indexes support known query patterns
- Migration strategy is tool-specific and includes zero-downtime approach
- Conventions documented (UUID, TIMESTAMPTZ, soft delete)

**Decision Options**: Approved / Approved with Recommendations / Revision Required

**On Approval**: Hand off to API Architect and Backend Lead
