# Microservices Architecture Patterns

---

## When to Use

Microservices are appropriate when:

- Different services need independent scaling
- Teams are organized around business capabilities
- Deployment velocity varies across components
- Different technology choices make sense per service

**Avoid** microservices when: the team is small (< 5), the domain is simple, or the operational overhead is not justified.

---

## Service Boundaries

### Decompose by Business Capability

- Each service owns a complete business function (Orders, Payments, Users, Notifications)
- Services own their data — no shared databases between services
- Services communicate via APIs or events, not direct database access

### Decompose by Subdomain (DDD)

- Use DDD Bounded Contexts to identify service boundaries
- Each Bounded Context becomes a candidate service
- Define Context Maps between services (Partnership, Customer/Supplier, etc.)

---

## Inter-Service Communication

### Synchronous (REST/gRPC)

- Use for queries and commands that need immediate responses
- Prefer gRPC for internal service-to-service communication (performance, contract enforcement)
- REST for external/public APIs
- Implement circuit breakers to prevent cascading failures
- Set timeouts per service (e.g., 500ms default, 2s max)

### Asynchronous (Events/Queues)

- Use for commands that don't need immediate responses
- Use for propagating state changes to interested services
- Prefer message queues (RabbitMQ, SQS) for command-style messages
- Prefer event streams (Kafka) for event notifications
- Event naming: past tense (`OrderPlaced`, `PaymentReceived`)

---

## Choreography vs. Orchestration

### Choreography (Event-Driven)

- Services react to events published by other services
- **Pro**: Loose coupling, no central coordinator
- **Con**: Event flow is implicit, harder to trace
- Best for: simple workflows, fire-and-forget notifications

### Orchestration (Saga Pattern)

- A coordinator service manages the workflow
- **Pro**: Explicit flow, easier to monitor and debug
- **Con**: Coordinator becomes a dependency
- Best for: multi-step transactions, compensating actions

---

## Data Management

### Database per Service

- Each service has its own database — no shared access
- Services can choose the best database for their needs
- Data consistency is eventual across services

### Saga Pattern for Distributed Transactions

- **Choreography Saga**: Each service publishes events that trigger the next step
- **Orchestration Saga**: A coordinator sends commands and handles replies
- Compensating transactions roll back on failure

### API Composition vs. CQRS

- **API Composition**: Query multiple services and aggregate results
  - Simple to implement but can be slow for complex queries
- **CQRS**: Separate read and write models
  - Better for complex queries but adds architectural complexity

---

## Operational Concerns

### Service Discovery

- Use DNS-based (Kubernetes Services) or service mesh (Istio, Linkerd)
- Avoid client-side service discovery (Netflix Eureka pattern — outdated)

### Observability

- **Logging**: Structured JSON logs with correlation IDs (pass via headers)
- **Metrics**: RED metrics per service (Rate, Errors, Duration)
- **Tracing**: Distributed tracing with OpenTelemetry — trace services, not just requests

### Deployment

- Each service deploys independently
- Blue/green or canary deployments recommended
- API versioning for breaking changes
- Contract testing between services (Pact, Spring Cloud Contract)

---

## Anti-Patterns to Avoid

- **Shared database between services** — creates tight coupling
- **Too fine-grained services** — each service should own a meaningful capability
- **Chatty communication** — too many round-trips between services
- **No monitoring** — distributed systems fail in complex ways
- **Sync-only communication** — leads to cascading failures

---

## Related Knowledge

- `knowledge/architecture/cqrs-event-sourcing.md`
- `knowledge/api/rest-conventions.md`
- `knowledge/api/async-patterns.md`
- `knowledge/database/data-modeling-patterns.md`
