# Async / Event-Driven API Patterns

---

## Event-Driven Architecture Overview

```
Producer → Event Bus → Consumer(s)
```

Services communicate through events rather than direct API calls. Events represent facts that happened in the past: `OrderPlaced`, `PaymentReceived`, `UserRegistered`.

---

## Event Naming Conventions

| Pattern          | Example               | When                             |
| ---------------- | --------------------- | -------------------------------- |
| Past tense verb  | `OrderPlaced`         | Standard event name              |
| Noun + Verb past | `PaymentReceived`     | More descriptive                 |
| Domain prefix    | `billing.InvoicePaid` | For namespacing in large systems |

**Rules**:

- Always past tense (the event has already happened)
- Use PascalCase for event type names
- Use snake_case for event fields
- Include a version in the event schema: `OrderPlaced_v1`

---

## Event Formats

### CloudEvents (Recommended)

Standard format for describing event data:

```json
{
  "specversion": "1.0",
  "type": "com.example.order.placed",
  "source": "/orders/123",
  "id": "evt_abc123",
  "time": "2026-07-06T12:00:00Z",
  "datacontenttype": "application/json",
  "subject": "order/123",
  "data": {
    "order_id": "123",
    "customer_id": "456",
    "total": 2999,
    "items": [{ "product_id": "789", "quantity": 2, "price": 1499 }]
  }
}
```

### Custom Envelope

```json
{
  "event_id": "evt_abc123",
  "event_type": "OrderPlaced",
  "event_version": 1,
  "producer": "order-service",
  "created_at": "2026-07-06T12:00:00Z",
  "correlation_id": "corr_xyz789",
  "data": { ... }
}
```

---

## Delivery Guarantees

| Guarantee     | Meaning                        | Implementation                                 |
| ------------- | ------------------------------ | ---------------------------------------------- |
| At-most-once  | Event may be lost              | Fire and forget — no retry                     |
| At-least-once | Event delivered, may duplicate | Retry on failure, consumers must be idempotent |
| Exactly-once  | Event delivered exactly once   | Idempotent consumers + deduplication           |

**Recommendation**: At-least-once for most systems. Make consumers idempotent.

---

## Consumer Idempotency

Consumers must handle duplicate events safely:

```typescript
async function handleOrderPlaced(event) {
  // Check if already processed
  const processed = await eventStore.findById(event.event_id);
  if (processed) return; // Already handled — skip

  // Process the event
  await processOrder(event.data);

  // Mark as processed
  await eventStore.markProcessed(event.event_id);
}
```

---

## Retry & Dead Letter Queue (DLQ)

```mermaid
flowchart LR
  A[Event Bus] --> B[Consumer]
  B -->|Success| C[Acknowledge]
  B -->|Failure| D[Retry Queue]
  D -->|Max retries reached| E[DLQ]
  E --> F[Manual Review]
```

**Retry Strategy**: Exponential backoff (1s, 2s, 4s, 8s, 16s → max 5 retries)

**DLQ**: Failed events go to a dead letter queue for manual inspection and replay.

---

## Message Ordering

| Approach         | Guarantee                            | Cost                                              |
| ---------------- | ------------------------------------ | ------------------------------------------------- |
| No ordering      | Events may arrive in any order       | Lowest                                            |
| Per-key ordering | Events with same key arrive in order | Moderate                                          |
| Global ordering  | All events arrive in order           | Highest (not recommended for distributed systems) |

**Recommendation**: Partition by key (order_id, customer_id) for per-key ordering. Avoid global ordering.

---

## AsyncAPI Specification

For event-driven APIs, use the AsyncAPI specification to document channels, events, and schemas:

```yaml
asyncapi: 3.0.0
info:
  title: Order Events
  version: 1.0.0
channels:
  order.events:
    address: order.events
    messages:
      OrderPlaced:
        $ref: "#/components/messages/OrderPlaced"
operations:
  onOrderPlaced:
    action: receive
    channel:
      $ref: "#/channels/order.events"
```

---

## Related Knowledge

- `standards/models/architecture/aes-async.md` — AES-ASYNC spec
- `knowledge/architecture/cqrs-event-sourcing.md`
- `knowledge/architecture/microservices.md`
