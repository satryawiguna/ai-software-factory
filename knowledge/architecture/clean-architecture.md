# Clean / Hexagonal Architecture Patterns

---

## Core Principle

Dependency Inversion: Dependencies point **inward** toward domain logic. Outer layers (infrastructure, UI) depend on inner layers (domain, application), never the reverse.

---

## Layered Structure

```
┌────────────────────────────────────┐
│         Infrastructure             │  ← DB, Web, Message Queue, File System
├────────────────────────────────────┤
│         Application                │  ← Use Cases, Ports, Service Interfaces
├────────────────────────────────────┤
│         Domain                     │  ← Entities, Value Objects, Domain Events
└────────────────────────────────────┘
```

### Domain Layer (Innermost)

- Business entities and value objects
- Domain events
- Repository interfaces (ports)
- Business rule exceptions
- **No dependencies** on frameworks, databases, or external libraries

### Application Layer

- Use cases / application services
- Input/output DTOs
- Port interfaces (what the application needs from outside)
- Orchestration of domain logic
- **Depends only on Domain layer**

### Infrastructure Layer (Outermost)

- Database repositories (implementing ports)
- Web controllers / API endpoints
- Message queue consumers/producers
- External service clients
- **Depends on Application and Domain layers**

---

## Key Patterns

### Dependency Injection

- Wire infrastructure implementations into application ports
- Frameworks: NestJS, Spring Boot, ASP.NET Core, manual DI
- Configuration at composition root (application entry point)

### Repository Pattern

- Interface in Domain layer: `interface UserRepository { findById(id): User }`
- Implementation in Infrastructure: `class PostgresUserRepository implements UserRepository`
- Domain layer never knows about Postgres

### Use Case Pattern

- Single responsibility per use case
- Input: Use case DTO
- Output: Response DTO or Result type
- Orchestrates domain entities and calls port interfaces

```typescript
class CreateOrderUseCase {
  constructor(
    private orderRepo: OrderRepository,
    private paymentService: PaymentPort,
    private notificationService: NotificationPort,
  ) {}

  async execute(input: CreateOrderDTO): Promise<OrderResponse> {
    const order = Order.create(input.items, input.customerId);
    await this.orderRepo.save(order);
    await this.paymentService.charge(order.total);
    await this.notificationService.sendOrderConfirmation(order);
    return OrderResponse.from(order);
  }
}
```

### CQS/CQRS

- Commands: methods that change state (return void)
- Queries: methods that return data (don't change state)
- In CQRS: separate command stack from query stack entirely

---

## When to Use

| Situation                      | Recommendation                               |
| ------------------------------ | -------------------------------------------- |
| Complex business logic         | ✅ Use Clean Architecture                    |
| Simple CRUD                    | ❌ Overkill — use flat structure             |
| Long-lived enterprise app      | ✅ Use Clean Architecture                    |
| Prototype / MVP                | ❌ Start simple, refactor later              |
| Microservice with simple logic | ⚠️ Consider if Clean Architecture adds value |

---

## Common Mistakes

- **Anemic domain model** — domain objects with only getters/setters, no behavior
- **Leaking infrastructure** — SQL queries or HTTP calls in domain layer
- **Over-engineering** — Clean Architecture for a 3-endpoint CRUD API
- **Ignoring tests** — the dependency inversion makes testing easier; use it
- **Too many abstractions** — not every external dependency needs a port/adapter pair

---

## Related Knowledge

- `knowledge/implementation/testing-strategies.md`
- `knowledge/architecture/cqrs-event-sourcing.md`
