# CQRS & Event Sourcing Patterns

---

## CQRS (Command Query Responsibility Segregation)

### Core Concept

Separate read models from write models. Commands change state. Queries read state. They use different models, different databases, and different code paths.

### When to Use CQRS

| Scenario                                                           | Recommendation                   |
| ------------------------------------------------------------------ | -------------------------------- |
| Complex domain with different read/write shapes                    | ✅ Use CQRS                      |
| High read/write asymmetry (many more reads than writes)            | ✅ Use CQRS                      |
| Simple CRUD                                                        | ❌ Overkill — single model works |
| Reporting requirements differ significantly from operational model | ✅ Use CQRS                      |

### Command Side

- Receives commands (imperative: `CreateOrder`, `UpdateUserProfile`)
- Validates business rules
- Applies changes to the write model
- Publishes events
- Returns success/failure (not data)

### Query Side

- Receives queries (declarative: `GetOrderSummary`, `SearchUsers`)
- Reads from optimized read models (denormalized, materialized views)
- Returns data
- Never modifies state

### Implementation Approaches

**Simple CQRS** (no event sourcing):

- Same database, different models
- Write model: normalized (3NF)
- Read model: denormalized (view tables, materialized views)

**Full CQRS** (with event sourcing):

- Write model: event store (append-only)
- Read model: projections built from events
- See Event Sourcing section

---

## Event Sourcing

### Core Concept

Store state changes as an append-only log of events. Current state is derived by replaying all events.

### When to Use Event Sourcing

| Scenario                                      | Recommendation                |
| --------------------------------------------- | ----------------------------- |
| Audit trail is a requirement                  | ✅ Excellent fit              |
| Temporal queries (state at any point in time) | ✅ Excellent fit              |
| Complex domain with rich history              | ✅ Good fit                   |
| Simple CRUD with no audit needs               | ❌ Overkill                   |
| Team has no experience with event sourcing    | ⚠️ Significant learning curve |

### Event Store

- Append-only log of events
- Each event represents a fact: `OrderPlaced`, `PaymentReceived`, `OrderShipped`
- Events are immutable — never updated or deleted
- Current state is a projection of all events

### Projections

- Read models built from event streams
- Can be rebuilt from scratch by replaying events
- Multiple projections can serve different read needs
- Projections can be optimized for specific queries

### Snapshots

- Periodically save the current state to avoid replaying all events
- Balance: too frequent = storage overhead, too rare = slow recovery
- Rule of thumb: snapshot every N events (N = 100-1000)

---

## Combining CQRS + Event Sourcing

```
Command → Command Handler → Domain Logic → Event Store (append)
                                                     ↓
                                              Event Bus
                                              ↓        ↓
                                       Projection 1  Projection 2
                                           ↓              ↓
                                       Read DB 1      Read DB 2
```

### Benefits

- Full audit trail (every state change is recorded)
- Temporal queries (what did the system look like at any point?)
- Multiple read models optimized for different queries
- Event-driven communication between bounded contexts

### Challenges

- Event schema evolution (events are immutable — versioning is critical)
- Consistency is eventual (read models lag behind writes)
- Complexity is higher than traditional CRUD
- Testing requires careful event sequence management

### Event Versioning

- Events are immutable — you can't change past events
- Use schema versioning: `OrderPlaced_v1`, `OrderPlaced_v2`
- Upcasters convert old events to new schema on read
- Never delete or modify old events

---

## Anti-Patterns to Avoid

- **CQRS without reason** — don't split models if you don't need different read/write shapes
- **Event sourcing without snapshots** — replaying 1M events on startup is slow
- **Missing event versioning** — you will need to change event schemas
- **Synchronous projections** — if a projection fails, the write should still succeed
- **Too many tiny events** — combine conceptually related changes into one event

---

## Related Knowledge

- `knowledge/architecture/microservices.md`
- `knowledge/database/data-modeling-patterns.md`
- `knowledge/api/async-patterns.md`
