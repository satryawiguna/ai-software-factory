# Data Modeling Patterns

---

## Primary Key Patterns

| Pattern        | When to Use                                 | Example                                                       |
| -------------- | ------------------------------------------- | ------------------------------------------------------------- |
| UUID v4        | Default for most systems                    | `gen_random_uuid()` in PostgreSQL                             |
| UUID v7        | Time-sorted UUIDs (good for B-tree indexes) | Temporal ordering + uniqueness                                |
| Auto-increment | Simple, single-region systems               | `SERIAL` / `BIGSERIAL` (PostgreSQL), `AUTO_INCREMENT` (MySQL) |
| ULID           | Sortable, URL-friendly unique IDs           | Better than UUID for display purposes                         |
| Natural Key    | When a business identifier exists naturally | `ISBN` for books, `ISO 3166` for countries                    |

**Recommendation**: UUID v4 for primary keys by default. Auto-increment only for single-region, low-volume tables.

---

## Inheritance Patterns

### Single Table Inheritance (STI)

One table for all types. A `type` column distinguishes rows.

```sql
CREATE TABLE vehicles (
  id UUID PRIMARY KEY,
  type VARCHAR(20) NOT NULL,  -- 'car', 'truck', 'motorcycle'
  brand VARCHAR(100),
  model VARCHAR(100),
  -- Car-specific
  doors INTEGER,
  -- Truck-specific
  payload_capacity INTEGER
);
```

**Pro**: Simple, single query. **Con**: Many nullable columns.

### Class Table Inheritance (CTI)

One base table + one table per subtype.

```sql
CREATE TABLE vehicles (
  id UUID PRIMARY KEY,
  brand VARCHAR(100),
  model VARCHAR(100)
);

CREATE TABLE cars (
  id UUID PRIMARY KEY REFERENCES vehicles(id),
  doors INTEGER NOT NULL
);

CREATE TABLE trucks (
  id UUID PRIMARY KEY REFERENCES vehicles(id),
  payload_capacity INTEGER NOT NULL
);
```

**Pro**: No nullable columns, normalized. **Con**: Multiple joins.

### Concrete Table Inheritance

Each subtype has its own complete table.

```sql
CREATE TABLE cars (
  id UUID PRIMARY KEY,
  brand VARCHAR(100),
  model VARCHAR(100),
  doors INTEGER NOT NULL
);

CREATE TABLE trucks (
  id UUID PRIMARY KEY,
  brand VARCHAR(100),
  model VARCHAR(100),
  payload_capacity INTEGER NOT NULL
);
```

**Pro**: No joins. **Con**: Duplicated columns, hard to query across types.

**Recommendation**: CTI for most cases. STI when subtypes share most columns. Concrete TI when subtypes have very different columns.

---

## Polymorphic Associations

### Anti-Pattern: Polymorphic Foreign Key

```sql
CREATE TABLE comments (
  id UUID PRIMARY KEY,
  commentable_type VARCHAR(20) NOT NULL,  -- 'Post' or 'Video'
  commentable_id UUID NOT NULL            -- No FK constraint possible
);
```

**Problem**: No referential integrity. Can't enforce FK constraint.

### Better: Concrete Polymorphic

```sql
CREATE TABLE post_comments (
  id UUID PRIMARY KEY,
  post_id UUID REFERENCES posts(id),
  body TEXT
);

CREATE TABLE video_comments (
  id UUID PRIMARY KEY,
  video_id UUID REFERENCES videos(id),
  body TEXT
);
```

### Best: Join Tables (for most cases)

```sql
CREATE TABLE comments (
  id UUID PRIMARY KEY,
  body TEXT
);

CREATE TABLE commentable_posts (
  comment_id UUID REFERENCES comments(id),
  post_id UUID REFERENCES posts(id),
  PRIMARY KEY (comment_id, post_id)
);

CREATE TABLE commentable_videos (
  comment_id UUID REFERENCES comments(id),
  video_id UUID REFERENCES videos(id),
  PRIMARY KEY (comment_id, video_id)
);
```

---

## EAV (Entity-Attribute-Value) — Use With Caution

```sql
CREATE TABLE product_attributes (
  product_id UUID REFERENCES products(id),
  attribute_name VARCHAR(100),
  attribute_value TEXT
);
```

**When to use**: Highly dynamic attributes (medical records, configurable products).
**Don't use**: When you know the schema in advance — just add columns.

---

## Soft Delete Pattern

```sql
ALTER TABLE users ADD COLUMN deleted_at TIMESTAMPTZ;
```

**Query pattern**: Always filter: `WHERE deleted_at IS NULL`

**Index**: Partial index for active records:

```sql
CREATE INDEX idx_users_active ON users(id) WHERE deleted_at IS NULL;
```

**Consider**: Should deleted records cascade to related records? Handle explicitly.

---

## Related Knowledge

- `knowledge/database/indexing-strategies.md`
- `knowledge/database/migration-strategies.md`
- `standards/models/architecture/aes-db.md` — AES-DB spec
