# AES-DB: Database Design Specification

Version: 1.0.0

Status: Draft

---

# Overview

AES-DB defines the required structure, metadata, engineering objects, quality criteria, and relationships for Database Design artifacts within the AI Software Factory.

Every Database Design produced within ASF must conform to this specification.

---

# Purpose

The Database Design artifact exists to:

- Translate architecture and requirements into a concrete, scalable data model.
- Define entities, relationships, constraints, and data access patterns.
- Document indexing strategy, migration plan, and data governance rules.
- Provide the foundation for API design and backend implementation.

---

# Ownership

| Role                   | Responsibility                                             |
| ---------------------- | ---------------------------------------------------------- |
| **Database Architect** | Primary owner — produces and maintains the Database Design |
| **Solution Architect** | Reviewer — ensures alignment with architecture             |
| **Backend Lead**       | Consumer — uses design for implementation                  |

---

# Required Metadata

```yaml
---
asf_artifact:
  name: "[Project Name] — Database Design"
  version: "1.0.0-draft.1"
  status: "Draft"
  specification: "AES-DB v1.0.0"
  owner: "Database Architect"
  reviewers:
    - "Solution Architect"
    - "Backend Lead"
  consumers:
    - "API Architect"
    - "Backend Lead"
    - "DevOps Lead"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
  related_artifacts:
    - "API Specification (AES-API)"
  quality_gate: "Gate 4 — Database Review"
---
```

---

# Required Sections

## 1. Entities & Relationships

Define the core data entities and their relationships.

Must include for each entity:

- **Name**: Entity name (singular, PascalCase)
- **Description**: What this entity represents
- **Relationships**: Other entities it relates to, with cardinality (1:1, 1:M, M:M) and optionality
- **ERD**: Entity Relationship Diagram (Mermaid erDiagram or similar)

## 2. Table Definitions

Detailed column specifications for each table.

Must include for each column:

- **Name**: Column name (snake_case)
- **Type**: Data type (e.g., UUID, VARCHAR(255), INTEGER, TIMESTAMPTZ, JSONB)
- **Constraints**: PRIMARY KEY, NOT NULL, UNIQUE, DEFAULT, CHECK
- **Nullable**: Yes/No
- **Description**: What this column stores

## 3. Primary & Foreign Keys

Define key structure and referential integrity.

Must include:

- **Primary keys**: Which columns form the PK (UUID recommended over auto-increment)
- **Foreign keys**: Child table, parent table, columns, on-delete behavior (CASCADE, SET NULL, RESTRICT)
- **Alternate keys / unique constraints**: Business-level unique identifiers

## 4. Index Strategy

Define indexes required for query performance.

Each index must include:

- **Name**: Index name convention: `idx_[table]_[column]`
- **Columns**: Columns included
- **Type**: B-tree, Hash, GIN, GiST, BRIN, etc.
- **Covering columns**: INCLUDE columns for index-only scans
- **Rationale**: Which query pattern this index supports

## 5. Constraints

Define additional constraints beyond keys.

Must include:

- **Check constraints**: Value range validation (e.g., `status IN ('active', 'inactive')`)
- **Exclusion constraints**: For non-overlapping data (e.g., booking time ranges)
- **Trigger constraints**: If triggers enforce business rules

## 6. Migration Strategy

Define how schema changes are versioned and applied.

Must include:

- **Migration tool**: Alembic, Prisma Migrate, Flyway, etc.
- **Naming convention**: Migration file naming (e.g., `YYYYMMDD_HHMMSS_description.sql`)
- **Versioning**: How migrations are ordered and tracked
- **Zero-downtime migrations**: Strategy for avoiding locks on production (expand-migrate-contract pattern, use of `CONCURRENTLY`)
- **Rollback**: How to revert a migration

## 7. Data Types & Conventions

Define consistent data type usage.

Must include:

- **Primary keys**: UUID vs. auto-increment (UUID recommended for distributed systems)
- **Timestamps**: Always `TIMESTAMPTZ` (with timezone), never `TIMESTAMP` or `DATETIME`
- **Soft delete**: Pattern used (`deleted_at TIMESTAMPTZ NULL`) and how queries filter it
- **Audit columns**: Standard columns on every table (`created_at`, `updated_at`, `created_by`, `updated_by`)
- **JSON/JSONB**: When to use vs. normalized tables

## 8. Performance Considerations

Define strategies for data access performance.

Must include:

- **Query patterns**: Common read/write patterns per entity
- **Connection pooling**: Pooling strategy and expected pool size
- **Read replicas**: Which queries can use read replicas vs. primary
- **Partitioning**: Table partitioning strategy (range, list, hash) for large tables
- **Materialized views**: If needed, with refresh strategy

## 9. Security

Define data security measures.

Must include:

- **Column-level encryption**: Which columns are encrypted (PII, passwords, tokens)
- **Row-Level Security (RLS)**: If multi-tenant, how RLS is configured
- **Audit logging**: Which tables/columns require change tracking
- **Data masking**: If production data is used in non-production environments

## 10. Seed Data

Define reference data and initial data requirements.

Must include:

- **Lookup tables**: Static data (statuses, types, categories) with values
- **Default configurations**: System settings, feature flags
- **Test seed data**: Required test data for development (optional)

---

# Optional Sections

| Section                            | When to Include                                      |
| ---------------------------------- | ---------------------------------------------------- |
| **Full-Text Search Configuration** | When PostgreSQL full-text search is used             |
| **Time-Series Data Strategy**      | When handling time-series data (TimescaleDB, etc.)   |
| **Graph Data Strategy**            | When using graph relationships (table vs. extension) |
| **Multi-Tenancy Strategy**         | For SaaS applications (shared DB vs. separate DBs)   |

---

# Engineering Objects

| Object         | Fields                                                       |
| -------------- | ------------------------------------------------------------ |
| **Entity**     | Name, Description, Relationships[], Columns[]                |
| **Column**     | Name, Type, Constraints[], Nullable, Default, Description    |
| **Index**      | Name, Table, Columns[], Type, CoveringColumns[], Rationale   |
| **ForeignKey** | Name, ChildTable, ParentTable, Columns[], OnDelete, OnUpdate |
| **Migration**  | ID, Description, File, UpSQL, DownSQL, Dependencies[]        |

---

# Quality Gate Criteria

| Dimension          | Criteria                                                                |
| ------------------ | ----------------------------------------------------------------------- |
| **Completeness**   | All entities, columns, keys, and indexes are defined                    |
| **Relationships**  | All FKs are defined; no orphaned relationships; cardinality is accurate |
| **Constraints**    | All applicable constraints are documented                               |
| **Index Strategy** | Indexes exist for all known query patterns; no redundant indexes        |
| **Performance**    | Query patterns are documented; partitioning considered for large tables |
| **Migration**      | Migration strategy is tool-specific and includes zero-downtime approach |

---

# Downstream Consumers

| Role          | Artifact Produced             |
| ------------- | ----------------------------- |
| API Architect | API Specification (AES-API)   |
| Backend Lead  | Backend Implementation Plan   |
| DevOps Lead   | Deployment Guide (AES-DEPLOY) |

---

# Related Documents

- `docs/07-quality-gates.md` — Gate 4 — Database Review
- `checklists/database-review.md` — Gate 4 checklist
- `templates/Database-Design.md` — Template implementing this specification
- `schemas/aes-db.schema.json` — Machine-validatable schema
- `knowledge/database/` — Database patterns and indexing strategies
