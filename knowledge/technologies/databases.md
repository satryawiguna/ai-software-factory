# Database Technology Recommendations

---

## Database Options

### PostgreSQL (Recommended Primary)

| Aspect           | Detail                                     |
| ---------------- | ------------------------------------------ |
| Type             | Relational (SQL)                           |
| License          | Open Source                                |
| ACID             | ✅ Full                                    |
| Extensions       | PostGIS, pgvector, TimescaleDB, pg_partman |
| JSONB            | ✅ Excellent document support              |
| Full-text search | ✅ Built-in (tsvector/tsquery)             |
| Replication      | Streaming, logical replication             |
| Cloud            | RDS, Cloud SQL, Supabase, Neon             |

**Best for**: Default choice for most applications. Web apps, SaaS, analytics, geospatial.

### Redis

| Aspect          | Detail                                                   |
| --------------- | -------------------------------------------------------- |
| Type            | In-memory key-value                                      |
| Persistence     | Optional (RDB/AOF)                                       |
| Use cases       | Caching, session storage, rate limiting, pub/sub, queues |
| Data structures | Strings, hashes, lists, sets, sorted sets, streams       |

**Best for**: Caching, real-time features, session management.

### MongoDB

| Aspect    | Detail                                      |
| --------- | ------------------------------------------- |
| Type      | Document (NoSQL)                            |
| Schema    | Flexible, schema-less                       |
| Use cases | Content management, catalogs, event logging |
| ACID      | ✅ (since v4.0, document-level)             |

**Best for**: Flexible schemas, rapid prototyping, content storage.

### Elasticsearch

| Aspect    | Detail                                         |
| --------- | ---------------------------------------------- |
| Type      | Search engine / analytics                      |
| Use cases | Full-text search, log analytics, observability |
| Query     | JSON-based, powerful aggregations              |

**Best for**: Search-heavy applications, log analysis, observability.

---

## Decision Matrix

| Need                     | Primary                  | Secondary                          |
| ------------------------ | ------------------------ | ---------------------------------- |
| General web app          | PostgreSQL               | —                                  |
| High-performance caching | PostgreSQL               | Redis                              |
| Full-text search         | PostgreSQL (built-in)    | Elasticsearch (for complex search) |
| Time-series data         | PostgreSQL (TimescaleDB) | —                                  |
| Vector embeddings (AI)   | PostgreSQL (pgvector)    | Pinecone, Weaviate                 |
| Session storage          | Redis                    | —                                  |
| Message queue            | PostgreSQL (pgmq)        | Redis or RabbitMQ                  |
| Flexible document model  | PostgreSQL (JSONB)       | MongoDB                            |
| Log analytics            | Elasticsearch            | —                                  |
| Geo queries              | PostgreSQL (PostGIS)     | —                                  |

---

## Database Hosting

| Service    | Type                    | Best For                        |
| ---------- | ----------------------- | ------------------------------- |
| AWS RDS    | Managed relational      | Production AWS apps             |
| AWS Aurora | Cloud-native relational | High-performance, multi-AZ      |
| Neon       | Serverless PostgreSQL   | Development, auto-scaling       |
| Supabase   | BaaS with PostgreSQL    | Full-stack, real-time           |
| Railway    | Managed hosting         | Small teams, simple deployments |
| Fly.io     | Edge PostgreSQL         | Global distribution             |

**Recommendation**: Start with a managed PostgreSQL (Neon for dev, RDS/Aurora for production).

---

## Related Knowledge

- `knowledge/database/data-modeling-patterns.md`
- `knowledge/database/indexing-strategies.md`
- `knowledge/database/migration-strategies.md`
