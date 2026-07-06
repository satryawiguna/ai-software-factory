# ADR-002: Database Technology

## Status

Accepted

## Context

TaskFlow needs a relational database for structured project/ task/tracking data. Requirements: ACID compliance, JSON support for flexible metadata, multi-tenant data isolation, and full-text search for task descriptions.

## Decision

We will use PostgreSQL 16 with Row-Level Security (RLS) for multi-tenancy.

## Alternatives Considered

| Alternative | Reason Not Chosen                                                   |
| ----------- | ------------------------------------------------------------------- |
| MySQL       | Weaker JSON support, no RLS, less mature full-text search           |
| MongoDB     | No ACID transactions for multi-document operations, no built-in RLS |
| SQLite      | Cannot handle concurrent write load at scale                        |

## Consequences

**Positive**:

- JSONB columns for flexible metadata on tasks and projects
- RLS provides tenant isolation without application-level filtering
- Built-in full-text search (tsvector) eliminates need for Elasticsearch initially
- Strong ecosystem (Prisma ORM, pgvector for future AI features)

**Negative**:

- RLS adds complexity to migration scripts
- Connection management requires pooling (PgBouncer)

**Neutral**:

- PostgreSQL expertise is widely available
