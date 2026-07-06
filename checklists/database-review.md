# Gate 4 — Database Review Checklist

**Validates**: Database Design (AES-DB)

**Owner**: Database Architect

---

## Completeness

- [ ] All entities are defined with descriptions
- [ ] All columns are specified with types and constraints
- [ ] Primary and foreign keys are defined
- [ ] Index strategy is documented for known query patterns
- [ ] Migration strategy is defined (tool, naming, zero-downtime)
- [ ] Data type conventions are documented

## Relationships

- [ ] All foreign keys have correct cardinality
- [ ] No orphaned relationships
- [ ] Referential integrity rules are defined (ON DELETE behavior)

## Constraints

- [ ] Unique constraints are defined for business keys
- [ ] Check constraints are defined for value ranges
- [ ] NOT NULL constraints are appropriate

## Index Strategy

- [ ] Indexes exist for all known query patterns
- [ ] No redundant or unused indexes
- [ ] Index types (B-tree, GIN, etc.) are appropriate

## Performance

- [ ] Query patterns are documented
- [ ] Partitioning is considered for large tables
- [ ] Connection pooling strategy is defined

## Decision

- [ ] Approved
- [ ] Approved with Recommendations
- [ ] Revision Required
