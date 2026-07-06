# C4 Model Conventions

---

## Overview

The C4 Model (Context, Container, Component, Code) provides a hierarchical way to visualize software architecture. This document defines ASF conventions for using C4 diagrams in architecture documents.

---

## Level 1 — System Context

### Purpose

Show the system in its environment — users, external systems, and how they interact.

### Convention

```mermaid
C4Context
  title System Context — [System Name]

  Person(user, "User Role", "Description of user")
  System(system, "Our System", "What the system does")
  System_Ext(externalApi, "External API", "Third-party service")
  System_Ext(externalDb, "Legacy DB", "Existing data source")

  Rel(user, system, "Uses", "HTTPS")
  Rel(system, externalApi, "Integrates with", "REST")
  Rel(system, externalDb, "Reads from", "SQL")
```

### Rules

- Every person and system must have a name AND description
- External systems/system actors are grey (`System_Ext`)
- Our system is blue (`System`)
- Label relationships with protocol and direction

---

## Level 2 — Container

### Purpose

Show the high-level technology landscape — services, data stores, message queues, caches.

### Convention

```mermaid
C4Container
  title Container Diagram — [System Name]

  Person(user, "User", "Description")

  Container_Boundary(system, "Our System") {
    Container(web, "Web App", "Next.js 14", "Frontend")
    Container(api, "API Service", "Node.js 22", "REST API")
    ContainerDb(db, "Database", "PostgreSQL 16", "Primary data store")
    ContainerDb(cache, "Cache", "Redis 7", "Session & cache")
    Container(queue, "Message Queue", "RabbitMQ", "Async processing")
  }

  Rel(user, web, "Uses", "HTTPS")
  Rel(web, api, "Fetches data", "REST")
  Rel(api, db, "Reads/Writes", "SQL")
  Rel(api, cache, "Caches", "Redis protocol")
  Rel(api, queue, "Publishes events", "AMQP")
```

### Rules

- Each container needs: name, technology, responsibility
- Color code: `Container` for apps/services, `ContainerDb` for data stores, `Container_Boundary` for grouping
- Show technology versions (e.g., "PostgreSQL 16", "Node.js 22")

---

## Level 3 — Component

### Purpose

Show the internal structure of a single container — its major components and their interactions.

### Convention

```mermaid
C4Component
  title Component Diagram — API Service

  ContainerDb(db, "Database", "PostgreSQL 16")

  Component_Boundary(api, "API Service") {
    Component(controller, "UserController", "Express Router", "Handles user endpoints")
    Component(service, "UserService", "Service Layer", "Business logic")
    Component(repo, "UserRepository", "Data Access", "Database operations")
    Component(auth, "AuthMiddleware", "Middleware", "JWT validation")
  }

  Rel(controller, service, "Calls")
  Rel(service, repo, "Uses")
  Rel(repo, db, "Reads/Writes")
  Rel(auth, controller, "Protects")
```

### Rules

- Only create component diagrams for architecturally significant containers
- Include key interfaces and data flows
- Show how components relate (calls, uses, listens to, etc.)

---

## Diagram Placement in AES-ARCH

| Diagram        | Section                            | Required?                       |
| -------------- | ---------------------------------- | ------------------------------- |
| System Context | Section 2 — System Context         | ✅ Required                     |
| Container      | Section 3 — Container Architecture | ✅ Required                     |
| Component      | Section 4 — Component Architecture | ⚠️ For critical containers only |

---

## Mermaid C4 Syntax Reference

| Element            | Mermaid Tag                            | When to Use                   |
| ------------------ | -------------------------------------- | ----------------------------- |
| Person             | `Person(name, label, description)`     | System users                  |
| System             | `System(name, label, description)`     | Our system (Level 1)          |
| System_Ext         | `System_Ext(name, label, description)` | External systems              |
| Container          | `Container(name, label, tech, desc)`   | App/services (Level 2)        |
| ContainerDb        | `ContainerDb(name, label, tech, desc)` | Data stores                   |
| Container_Boundary | `Container_Boundary(name, label)`      | Group containers              |
| Component          | `Component(name, label, tech, desc)`   | Internal components (Level 3) |
| Component_Boundary | `Component_Boundary(name, label)`      | Group components              |
| Rel                | `Rel(from, to, label, tech)`           | Any relationship              |

---

## Color Conventions

| Color                | Meaning                             |
| -------------------- | ----------------------------------- |
| Blue (default)       | System or container being described |
| Grey (`_Ext` suffix) | External system or container        |
| Green (`Db` suffix)  | Database / data store               |

---

## Related Knowledge

- `templates/Architecture.md` — Architecture template
- `standards/models/architecture/aes-arch.md` — AES-ARCH spec
