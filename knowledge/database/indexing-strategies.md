# Database Indexing Strategies

---

## Index Types

| Type                 | Use Case                                                                | Example                                 |
| -------------------- | ----------------------------------------------------------------------- | --------------------------------------- |
| **B-tree** (default) | General purpose: equality, range, sorting                               | Most indexes                            |
| **Hash**             | Equality lookups only                                                   | `WHERE status = 'active'`               |
| **GIN**              | Array/inverted indexes, full-text search                                | JSONB queries, text search              |
| **GiST**             | Full-text search (better ranking than GIN), geometric data, range types | `tsvector` columns, `@@` operator       |
| **BRIN**             | Large, sequentially ordered tables                                      | Time-series data, logs                  |
| **SP-GiST**          | Clustered data, network addresses                                       | GIS data                                |
| **Covering**         | Includes extra columns for index-only scans                             | `CREATE INDEX ... INCLUDE (col1, col2)` |

**Recommendation**: Start with B-tree. Use GIN for JSONB queries. Use BRIN for time-series.

---

## When to Index

**Always index**:

- Primary keys (auto-indexed)
- Foreign keys (for JOIN performance)
- Columns used in `WHERE` clauses with high selectivity
- Columns used in `ORDER BY` and `GROUP BY`
- Columns used in `JOIN` conditions

**Never index** (generally):

- Columns with very low selectivity (boolean, gender — unless combined with other columns)
- Columns rarely used in queries
- Small tables (< 1000 rows)

---

## Composite Indexes

```sql
-- Good: covers queries filtering by both columns
CREATE INDEX idx_orders_user_status ON orders(user_id, status);

-- This query can use the index efficiently:
SELECT * FROM orders WHERE user_id = '123' AND status = 'active';

-- Rule: Most selective column first
-- In this case, user_id is more selective than status
```

**Rules**:

- Most selective column first
- Index can be used for prefix columns: `(a, b, c)` covers `WHERE a = ?`, `WHERE a = ? AND b = ?`, and `WHERE a = ? AND b = ? AND c = ?`
- Index cannot skip columns: `(a, b, c)` does NOT cover `WHERE b = ? AND c = ?`

---

## Indexing Common Patterns

### Time-based queries

```sql
-- For queries filtering by date range
CREATE INDEX idx_orders_created_at ON orders(created_at);
SELECT * FROM orders WHERE created_at >= '2026-01-01' AND created_at < '2026-02-01';
```

### JSONB queries

```sql
-- For JSONB path queries
CREATE INDEX idx_users_metadata ON users USING GIN (metadata);
SELECT * FROM users WHERE metadata @> '{"plan": "premium"}';
```

### Full-text search

```sql
ALTER TABLE posts ADD COLUMN search_vector tsvector;
CREATE INDEX idx_posts_search ON posts USING GIN (search_vector);

-- Query
SELECT * FROM posts WHERE search_vector @@ to_tsquery('english', 'search terms');
```

### Partial indexes (highly recommended)

```sql
-- Index only active orders (smaller, faster)
CREATE INDEX idx_orders_active ON orders(created_at) WHERE status = 'active';

-- Index unprocessed events
CREATE INDEX idx_events_unprocessed ON events(created_at) WHERE processed_at IS NULL;
```

---

## Index Maintenance

| Activity              | Frequency                     | Command                      |
| --------------------- | ----------------------------- | ---------------------------- |
| Update statistics     | Daily / after large changes   | `ANALYZE`                    |
| Rebuild indexes       | Weekly for heavy-write tables | `REINDEX INDEX name`         |
| Remove unused indexes | Monthly audit                 | Check `pg_stat_user_indexes` |

---

## Detecting Missing Indexes

```sql
-- PostgreSQL: find slow queries
SELECT query, calls, total_time, rows, shared_blks_hit, shared_blks_read
FROM pg_stat_statements
ORDER BY total_time DESC
LIMIT 10;

-- Look for sequential scans on large tables
SELECT relname, seq_scan, seq_tup_read
FROM pg_stat_user_tables
WHERE seq_scan > 1000 AND seq_tup_read > 100000
ORDER BY seq_tup_read DESC;
```

---

## Related Knowledge

- `knowledge/database/data-modeling-patterns.md`
- `standards/models/architecture/aes-db.md` — AES-DB spec
