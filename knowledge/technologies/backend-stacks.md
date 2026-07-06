# Backend Technology Stack Recommendations

---

## Stack Options

### Stack A: Node.js + TypeScript (Recommended for most web apps)

| Category          | Choice                                   | Rationale                                |
| ----------------- | ---------------------------------------- | ---------------------------------------- |
| Runtime           | Node.js 22+                              | LTS, large ecosystem, good performance   |
| Language          | TypeScript                               | Type safety, better DX                   |
| Framework         | Hono (modern) or Express (proven)        | Hono: fast, edge-ready, Zod integration  |
| ORM               | Prisma (modern) or Drizzle (lightweight) | Type-safe database access                |
| Validation        | Zod                                      | Runtime validation, TypeScript inference |
| Auth              | Lucia (modern) or NextAuth.js            | Battery-included auth                    |
| Testing           | Vitest + Supertest                       | Fast, Jest-compatible                    |
| API Documentation | tRPC (full-stack) or Scalar (REST)       | Type-safe APIs or OpenAPI docs           |

**Best for**: SaaS backend, REST APIs, full-stack JS/TS projects.

### Stack B: Go

| Category  | Choice                                    |
| --------- | ----------------------------------------- |
| Runtime   | Go 1.22+                                  |
| Framework | Chi (lightweight) or Fiber (Express-like) |
| ORM       | sqlc (type-safe SQL) or GORM              |
| Auth      | Custom JWT, OAuth2 library                |
| Testing   | Standard `testing` package                |
| API Docs  | swaggo (Swagger/OpenAPI)                  |

**Best for**: High-performance APIs, microservices, infrastructure tools.

### Stack C: Python

| Category   | Choice                                         |
| ---------- | ---------------------------------------------- |
| Runtime    | Python 3.12+                                   |
| Framework  | FastAPI (async) or Django (batteries-included) |
| ORM        | SQLAlchemy + Alembic (FastAPI) or Django ORM   |
| Validation | Pydantic (FastAPI) or Django serializers       |
| Auth       | FastAPI Users or django-allauth                |
| Testing    | pytest                                         |

**Best for**: AI/ML services, data processing, rapid prototyping.

---

## Decision Matrix

| Need                    | Choose                                     |
| ----------------------- | ------------------------------------------ |
| Full-stack JS/TS team   | Node.js + TypeScript                       |
| High-throughput API     | Go                                         |
| AI/ML integration       | Python (FastAPI)                           |
| Monolithic with admin   | Python (Django)                            |
| Microservices, polyglot | Node.js (APIs) + Go (performance-critical) |
| Event-driven            | Node.js + Kafka/RabbitMQ                   |
| GraphQL API             | Node.js + Yoga/GraphQL.js                  |
| tRPC end-to-end types   | Node.js + tRPC                             |

---

## API Frameworks Comparison

| Framework | Type                | Performance | Ecosystem | Learning Curve |
| --------- | ------------------- | ----------- | --------- | -------------- |
| Hono      | Edge-ready, Node.js | Very High   | Growing   | Low            |
| Express   | Node.js (classic)   | Medium      | Mature    | Low            |
| Fastify   | Node.js (fast)      | High        | Good      | Low            |
| FastAPI   | Python (async)      | High        | Good      | Medium         |
| Chi       | Go                  | Very High   | Good      | Low            |

---

## Database Drivers / ORMs

| ORM        | Language   | Type Safety | Performance | Migration Support |
| ---------- | ---------- | ----------- | ----------- | ----------------- |
| Prisma     | TypeScript | Excellent   | Medium      | ✅ Built-in       |
| Drizzle    | TypeScript | Excellent   | High        | ✅ Built-in       |
| SQLAlchemy | Python     | Good        | Medium      | ✅ Alembic        |
| sqlc       | Go         | Excellent   | Very High   | ❌ External       |
| GORM       | Go         | Limited     | Medium      | ✅ Built-in       |

---

## Related Knowledge

- `knowledge/technologies/databases.md`
- `knowledge/implementation/testing-strategies.md`
