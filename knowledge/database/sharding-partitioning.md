# Sharding & Partitioning Strategies

---

## Partitioning vs. Sharding

| Aspect       | Partitioning               | Sharding                          |
| ------------ | -------------------------- | --------------------------------- |
| Scope        | Within a single database   | Across multiple databases/servers |
| Transparency | Transparent to application | Application-aware                 |
| Complexity   | Low (managed by database)  | High (application logic required) |
| Scaling      | Scales query performance   | Scales storage and throughput     |
| Use case     | Large tables, time-series  | Global-scale, multi-region        |

---

## Table Partitioning (PostgreSQL)

### Range Partitioning

Data divided by continuous ranges (dates, IDs).

```sql
CREATE TABLE orders (
  id UUID NOT NULL,
  created_at TIMESTAMPTZ NOT NULL,
  total DECIMAL(10,2)
) PARTITION BY RANGE (created_at);

CREATE TABLE orders_2026_q1 PARTITION OF orders
  FOR VALUES FROM ('2026-01-01') TO ('2026-04-01');

CREATE TABLE orders_2026_q2 PARTITION OF orders
  FOR VALUES FROM ('2026-04-01') TO ('2026-07-01');
```

**Best for**: Time-series data, logs, historical records.

### List Partitioning

Data divided by discrete values.

```sql
CREATE TABLE users (
  id UUID NOT NULL,
  region VARCHAR(10) NOT NULL,
  name VARCHAR(255)
) PARTITION BY LIST (region);

CREATE TABLE users_eu PARTITION OF users
  FOR VALUES IN ('EU', 'UK', 'CH');

CREATE TABLE users_us PARTITION OF users
  FOR VALUES IN ('US', 'CA');
```

**Best for**: Multi-region, multi-tenant with distinct groups.

### Hash Partitioning

Data divided by hash of a key column.

```sql
CREATE TABLE events (
  id UUID NOT NULL,
  payload JSONB
) PARTITION BY HASH (id);

CREATE TABLE events_0 PARTITION OF events
  FOR VALUES WITH (MODULUS 4, REMAINDER 0);
CREATE TABLE events_1 PARTITION OF events
  FOR VALUES WITH (MODULUS 4, REMAINDER 1);
```

**Best for**: Evenly distributing data across partitions.

---

## Sharding Strategies

### Key-Based (Hash) Sharding

```text
shard = hash(shard_key) % number_of_shards

Example: shard = hash(customer_id) % 4
  customer_123 → shard 2
  customer_456 → shard 0
```

**Pro**: Even distribution. **Con**: Re-sharding requires re-hashing all data.

### Range-Based Sharding

```text
Shard 1: customers A-D
Shard 2: customers E-H
Shard 3: customers I-L
...
```

**Pro**: Easy to add new shards. **Con**: Risk of hot spots (active users in one range).

### Directory-Based Sharding

External lookup determines which shard contains the data.

```text
Lookup table: customer_id → shard_id
  customer_123 → shard_2
  customer_456 → shard_1
```

**Pro**: Flexible, easy to migrate. **Con**: Additional lookup, single point of failure.

---

## Choosing a Strategy

| Requirement                       | Recommendation                          |
| --------------------------------- | --------------------------------------- |
| Time-series data (logs, events)   | Range partitioning by time              |
| Multi-tenant with region affinity | List partitioning by region             |
| Even data distribution            | Hash partitioning or key-based sharding |
| Global-scale users                | Hash sharding + range partitioning      |
| Simple, large table               | Range or hash partitioning first        |
| Data needs to move between shards | Directory-based sharding                |

---

## Anti-Patterns

- **Cross-shard joins** — extremely slow; design to avoid them
- **Distributed transactions across shards** — use sagas instead
- **Resharding without planning** — design for resharding from day one
- **Sharding too early** — most applications never need sharding. Partition first, shard when necessary
- **Hot shard** — if one shard handles disproportionate load, re-evaluate shard key

---

## Related Knowledge

- `knowledge/database/indexing-strategies.md`
- `standards/models/architecture/aes-db.md` — AES-DB spec
