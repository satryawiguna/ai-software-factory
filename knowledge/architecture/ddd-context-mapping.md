# DDD Context Mapping Patterns

---

## Overview

Domain-Driven Design's strategic patterns define how different Bounded Contexts (subsystems, services, teams) relate to each other. These patterns help design service boundaries and integration strategies.

---

## Core Concepts

### Bounded Context

- A explicit boundary within which a particular domain model applies
- Each context has its own Ubiquitous Language
- Terms may mean different things in different contexts (e.g., "Customer" in Sales vs. "Customer" in Support)

### Ubiquitous Language

- A shared language between domain experts and developers
- Used in code, documentation, conversations, and tests
- Evolves as understanding of the domain deepens

---

## Context Mapping Patterns

### Partnership

Two contexts collaborate to deliver a shared goal. If one fails, both fail.

- **Integration**: Synchronous API calls or shared events
- **Governance**: Joint planning and coordination
- **Example**: Order Management and Inventory Management — they must stay in sync
- **When to use**: Tightly coupled business processes that can't be separated

### Shared Kernel

Teams share a small subset of the domain model (e.g., shared entities, value objects).

- **Integration**: Shared library, shared database (carefully)
- **Governance**: Both teams must agree on changes
- **Example**: Both Sales and Support reference the same `Customer` entity
- **When to use**: Two contexts genuinely need the same model
- **Risk**: Changes require coordination — slows both teams

### Customer / Supplier

Upstream context (Supplier) provides data/services to Downstream context (Customer).

- **Integration**: API or events from supplier to customer
- **Governance**: Supplier plans roadmap with customer input
- **Example**: Billing Service (Supplier) → Reporting Service (Customer)
- **When to use**: Clear dependency direction, customer needs influence supplier's roadmap

### Conformist

Downstream context accepts the upstream context's model without modification.

- **Integration**: Direct API consumption, model duplication
- **Governance**: Downstream conforms to upstream's decisions
- **Example**: Using a third-party CRM — you adapt to their data model
- **When to use**: No influence over the upstream, or upstream's model is good enough

### Anti-Corruption Layer (ACL)

Downstream context translates the upstream's model to its own model.

- **Integration**: Translation layer between contexts
- **Governance**: Downstream isolates itself from upstream changes
- **Example**: Translating a legacy system's customer format to your modern model
- **When to use**: Upstream's model is different, legacy, or poorly designed
- **Implementation**: Facade, Adapter, or Translator pattern

### Open-Host Service

Upstream provides a well-defined, stable protocol for downstream contexts.

- **Integration**: Published API (REST, gRPC, events)
- **Governance**: Published Language (the protocol is the contract)
- **Example**: Stripe API — many downstreams consume it without coordination
- **When to use**: Multiple downstream consumers, want loose coupling

### Published Language

A well-documented, shared language used across contexts.

- **Integration**: Events or documents using the published language
- **Governance**: The language is versioned and evolves independently
- **Example**: ISO 20022 for financial messages, OpenAPI for HTTP APIs
- **When to use**: Standardized industry formats, or need stable contracts

### Separate Ways

Contexts have no relationship — they operate independently.

- **Integration**: None
- **Example**: Marketing Site and Internal Admin Panel — no shared concepts
- **When to use**: No overlap in domain concepts

---

## Choosing the Right Pattern

| Situation                                      | Recommended Pattern   |
| ---------------------------------------------- | --------------------- |
| Tightly coupled, shared goal                   | Partnership           |
| Genuinely shared model                         | Shared Kernel         |
| One context needs data from another            | Customer/Supplier     |
| No influence over upstream, accept their model | Conformist            |
| Upstream model is messy or different           | Anti-Corruption Layer |
| Want stable API for multiple consumers         | Open-Host Service     |
| Industry standard format needed                | Published Language    |
| No relationship needed                         | Separate Ways         |

---

## Context Mapping in Architecture Documents

In AES-ARCH, the Integration Architecture section should reference these patterns:

```yaml
integration_patterns:
  - between: "Order Service" and "Payment Service"
    pattern: "Partnership"
    mechanism: "Saga (orchestration)"
  - between: "Payment Service" and "Legacy Accounting System"
    pattern: "Anti-Corruption Layer"
    mechanism: "REST API with translation layer"
```

---

## Related Knowledge

- `knowledge/architecture/microservices.md`
- `knowledge/implementation/testing-strategies.md` (contract testing between contexts)
