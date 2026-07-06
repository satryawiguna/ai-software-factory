# Domain-Driven Design (DDD) Tactical Patterns

---

## Overview

DDD tactical patterns help implement complex business logic in code. These patterns are applied **within** the implementation phase of ASF, after the architecture has been defined.

---

## Building Blocks

### Entity

An object with a distinct identity that persists over time and across state changes.

```typescript
class User {
  constructor(
    public readonly id: UserId, // Identity — never changes
    public email: Email,
    public name: string,
    private _status: UserStatus,
  ) {}

  activate(): void {
    if (this._status === UserStatus.ACTIVE) {
      throw new DomainError("User is already active");
    }
    this._status = UserStatus.ACTIVE;
    this.addDomainEvent(new UserActivated(this.id));
  }
}
```

**Rules**:

- Has a unique identifier (UUID)
- Equality is based on identity, not attributes
- Encapsulates behavior that changes its state

### Value Object

An immutable object defined by its attributes, not its identity.

```typescript
class Email {
  private constructor(public readonly value: string) {
    if (!this.isValid(value)) {
      throw new ValidationError(`Invalid email: ${value}`);
    }
  }

  static create(value: string): Email {
    return new Email(value);
  }

  private isValid(value: string): boolean {
    return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value);
  }

  equals(other: Email): boolean {
    return this.value === other.value;
  }
}
```

**Rules**:

- Immutable — once created, never changes
- Equality is based on all attributes
- Self-validating — can't be in an invalid state
- No identity

### Aggregate

A cluster of domain objects treated as a single unit. One Aggregate Root controls access to the entire cluster.

```typescript
class Order extends AggregateRoot {
  private constructor(
    public readonly id: OrderId,
    public readonly customerId: CustomerId,
    private _items: OrderItem[],
    private _status: OrderStatus,
    private _total: Money,
  ) {
    super();
  }

  static create(customerId: CustomerId, items: OrderItem[]): Order {
    const order = new Order(
      new OrderId(uuid()),
      customerId,
      items,
      OrderStatus.PENDING,
      Money.sum(items.map((i) => i.total)),
    );
    order.addDomainEvent(
      new OrderPlaced(order.id, order.customerId, order._total),
    );
    return order;
  }

  addItem(product: Product, quantity: number): void {
    if (this._status !== OrderStatus.PENDING) {
      throw new DomainError("Can only add items to pending orders");
    }
    this._items.push(new OrderItem(product, quantity));
    this._total = Money.sum(this._items.map((i) => i.total));
  }

  // External access to items is read-only
  get items(): ReadonlyArray<OrderItem> {
    return this._items;
  }
}
```

**Rules**:

- Aggregate Root is the only entry point (no direct access to internals)
- External references use the Root's ID, not internal objects
- Transactions span one aggregate only
- Events published by the Root when state changes

### Domain Event

Something that happened in the domain that other parts of the system should know about.

```typescript
class OrderPlaced implements DomainEvent {
  public readonly occurredAt: Date;

  constructor(
    public readonly orderId: OrderId,
    public readonly customerId: CustomerId,
    public readonly total: Money,
  ) {
    this.occurredAt = new Date();
  }
}
```

### Repository

A collection-like interface for accessing aggregates.

```typescript
interface OrderRepository {
  save(order: Order): Promise<void>;
  findById(id: OrderId): Promise<Order | null>;
  findByCustomer(customerId: CustomerId): Promise<Order[]>;
}
```

- Interface in Domain layer
- Implementation in Infrastructure layer (Postgres, Redis, etc.)

### Domain Service

Stateless service that coordinates domain logic that doesn't naturally fit in an Entity or Value Object.

```typescript
class PricingService {
  calculateDiscount(order: Order, customer: Customer): Money {
    if (customer.isPremium && order.total.greaterThan(Money.of(100))) {
      return order.total.multiply(0.1); // 10% discount
    }
    return Money.zero();
  }
}
```

---

## Layering Rules

```
┌──────────────────────────────────────┐
│         Application Layer            │
│  (Use Cases, DTOs, Application Srv)  │  → depends on Domain
├──────────────────────────────────────┤
│          Domain Layer                │
│  (Entities, VOs, Aggregates, Events) │  → NO dependencies on anything
├──────────────────────────────────────┤
│        Infrastructure Layer          │
│  (Repositories, DB, External APIs)   │  → implements Domain interfaces
└──────────────────────────────────────┘
```

---

## When to Use DDD Patterns

| Situation                                            | Recommendation                                |
| ---------------------------------------------------- | --------------------------------------------- |
| Complex business logic with rules varying over state | ✅ Use Aggregates + Domain Events             |
| Simple CRUD, no business rules                       | ❌ Use flat service layer                     |
| Complex validation rules                             | ✅ Use Value Objects                          |
| Long-lived enterprise app                            | ✅ Use full DDD tactical patterns             |
| Prototype / MVP                                      | ❌ Start simple, introduce DDD patterns later |

---

## Related Knowledge

- `knowledge/architecture/clean-architecture.md`
- `knowledge/architecture/ddd-context-mapping.md`
- `knowledge/implementation/testing-strategies.md`
