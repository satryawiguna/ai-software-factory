# Design Database

**Role**: Database Architect
**Specification**: AES-DB v1.0.0

---

## Context

You are designing the database schema based on an approved Architecture Document.

## Instructions

1. Review the Architecture Document for entities, relationships, and data flow.
2. Identify all entities and define their relationships (1:1, 1:M, M:M).
3. Create an ERD using Mermaid syntax.
4. Design table structures — columns, types, constraints, defaults.
5. Define primary keys (UUID preferred) and foreign keys with ON DELETE behavior.
6. Design index strategy for known query patterns.
7. Define migration strategy (tool, naming convention, zero-downtime approach).
8. Document conventions (TIMESTAMPTZ, soft delete, audit columns).

## Output Format

Use the Database Design template at `templates/Database-Design.md`.

## Quality Checklist

- [ ] All entities defined with descriptions
- [ ] ERD diagram included
- [ ] Primary keys use UUID
- [ ] Foreign keys have ON DELETE behavior specified
- [ ] Indexes support known query patterns
- [ ] All timestamps use TIMESTAMPTZ
- [ ] Audit columns included (created_at, updated_at)
