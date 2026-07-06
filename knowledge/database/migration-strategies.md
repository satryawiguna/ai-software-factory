# Database Migration Strategies

---

## Principles

1. **Every migration is reversible** — always provide an `up` AND `down` script
2. **Migrations are ordered** — named with timestamps for sequential application
3. **Migrations are immutable** — once applied, never modify a migration
4. **Test migrations** — always test both up and down on a staging database

---

## Migration Naming

```
YYYYMMDD_HHMMSS_description.sql
```

Examples:

- `20260706_120000_create_users.sql`
- `20260706_123000_add_orders_table.sql`
- `20260707_090000_add_status_to_orders.sql`

---

## Zero-Downtime Migrations (Expand-Migrate-Contract)

```mermaid
flowchart LR
  A[Expand] --> B[Migrate]
  B --> C[Contract]
```

### Step 1: Expand

Add new columns/tables without removing old ones. App still uses old schema.

```sql
-- Safe: adding a new column with a default
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
UPDATE users SET display_name = username;  -- Backfill
```

### Step 2: Migrate

Deploy code that reads/writes using the new schema. Old schema may still be populated.

### Step 3: Contract

After confirming new schema works, remove old columns/tables.

```sql
-- Remove the old column after verifying no code depends on it
ALTER TABLE users DROP COLUMN username;
```

---

## Safe vs. Unsafe Operations

| Operation                         | Safe (no downtime) | Requires Care                     | Locking          |
| --------------------------------- | ------------------ | --------------------------------- | ---------------- |
| Add column (nullable, no default) | ✅                 | —                                 | ✅ Minimal       |
| Add column with default           | —                  | ⚠️ Table rewrite in PostgreSQL    | ❌ Locks table   |
| Add index (CONCURRENTLY)          | ✅                 | ⚠️ Takes longer                   | ✅ Non-blocking  |
| Regular CREATE INDEX              | ❌                 | —                                 | ❌ Blocks writes |
| Add FK constraint (NOT VALID)     | ✅                 | ⚠️ Validate separately            | ✅ Non-blocking  |
| Drop column                       | —                  | ⚠️ Depends on size                | ❌ Locks table   |
| Rename column                     | —                  | ⚠️ Requires code deploy in phases | ❌ Locks table   |
| Add new table                     | ✅                 | —                                 | ✅ Safe          |

---

## Migration Patterns

### Adding a column with a default (safe approach)

```sql
-- 1. Add column as nullable (safe)
ALTER TABLE orders ADD COLUMN discount_percent DECIMAL(5,2);

-- 2. Backfill data in batches
UPDATE orders SET discount_percent = 0 WHERE discount_percent IS NULL;

-- 3. Add NOT NULL constraint
ALTER TABLE orders ALTER COLUMN discount_percent SET NOT NULL;
```

### Adding an index without locking

```sql
CREATE INDEX CONCURRENTLY idx_orders_user_id ON orders(user_id);
```

### Adding a foreign key without locking

```sql
-- Step 1: Add FK without validation
ALTER TABLE orders ADD CONSTRAINT fk_orders_users
  FOREIGN KEY (user_id) REFERENCES users(id) NOT VALID;

-- Step 2: Validate existing rows
ALTER TABLE orders VALIDATE CONSTRAINT fk_orders_users;
```

### Renaming a column (multi-step)

```sql
-- 1. Add new column
ALTER TABLE users ADD COLUMN email_address VARCHAR(255);

-- 2. Deploy code that reads old + writes both
-- 3. Backfill
UPDATE users SET email_address = email;

-- 4. Deploy code that reads/writes only new column
-- 5. Drop old column
ALTER TABLE users DROP COLUMN email;
```

---

## Migration Tools

| Tool           | Language              | Best For                            |
| -------------- | --------------------- | ----------------------------------- |
| Prisma Migrate | TypeScript/JS         | Node.js + PostgreSQL projects       |
| Alembic        | Python                | SQLAlchemy-based Python projects    |
| Flyway         | Java (works with any) | Java projects, enterprise           |
| Liquibase      | Java (works with any) | XML/YAML/JSON-based migrations      |
| dbmate         | Go (works with any)   | Simplicity, CLI-first               |
| pgroll         | Go                    | Zero-downtime PostgreSQL migrations |

---

## Related Knowledge

- `knowledge/database/data-modeling-patterns.md`
- `knowledge/database/sharding-partitioning.md`
- `standards/models/architecture/aes-db.md` — AES-DB spec
