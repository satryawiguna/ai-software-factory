---
asf_artifact:
  name: "[Project Name] — Database Design"
  version: "0.1.0-draft.1"
  status: "Draft"
  specification: "AES-DB v1.0.0"
  owner: "Database Architect"
  reviewers:
    - "Solution Architect"
    - "Backend Lead"
  consumers:
    - "API Architect"
    - "Backend Lead"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
  quality_gate: "Gate 4 — Database Review"
---

# [Project Name] — Database Design

## 1. Entities & Relationships

```mermaid
erDiagram
    ENTITY1 ||--o{ ENTITY2 : "has"
    ENTITY2 ||--|| ENTITY3 : "belongs to"
```

| Entity   | Description   | Relationships   |
| -------- | ------------- | --------------- |
| [Entity] | [Description] | [Relationships] |

---

## 2. Table Definitions

### `table_name`

| Column   | Type   | Constraints   | Nullable | Default           | Description   |
| -------- | ------ | ------------- | -------- | ----------------- | ------------- |
| id       | UUID   | PRIMARY KEY   | NO       | gen_random_uuid() | Primary key   |
| [column] | [type] | [constraints] | [Y/N]    | [default]         | [description] |

---

## 3. Index Strategy

| Index Name        | Table   | Columns   | Type   | Rationale       |
| ----------------- | ------- | --------- | ------ | --------------- |
| idx*[table]*[col] | [table] | [columns] | B-tree | [Query pattern] |

---

## 4. Migration Strategy

**Tool**: [e.g., Prisma Migrate, Alembic, Flyway]

**Convention**: `YYYYMMDD_HHMMSS_description.sql`

**Zero-Downtime**: [Expand-migrate-contract pattern details]

---

## 5. Data Types & Conventions

- **PKs**: UUID (recommended) / Auto-increment
- **Timestamps**: Always `TIMESTAMPTZ`
- **Soft delete**: `deleted_at TIMESTAMPTZ NULL`
- **Audit columns**: `created_at`, `updated_at`, `created_by`, `updated_by`

---

## Changelog

| Version       | Date       | Changes       | Author   |
| ------------- | ---------- | ------------- | -------- |
| 0.1.0-draft.1 | YYYY-MM-DD | Initial draft | [Author] |
