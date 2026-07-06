# ADR-001: Language & Framework Selection

## Status

Accepted

## Context

PaymentAPI needs high throughput (10,000+ TPS), low latency (< 50ms P99), strong concurrency support, and a small memory footprint. The team has experience with both Node.js and Go.

## Decision

We will use Go 1.22 with the Chi router.

## Alternatives Considered

| Alternative       | Reason Not Chosen                                            |
| ----------------- | ------------------------------------------------------------ |
| Node.js + Express | Higher memory usage, GC pauses affect latency predictability |
| Node.js + Fastify | Better than Express but still higher GC overhead than Go     |
| Python + FastAPI  | GIL limits concurrency for CPU-bound tasks                   |

## Consequences

**Positive**:

- Predictable low-latency performance (no GC pauses)
- Excellent concurrency model (goroutines)
- Small container image size (~10MB)
- Strong standard library (minimal dependencies)

**Negative**:

- Less ecosystem than Node.js for some payment-specific integrations
- Longer development time for simple CRUD compared to Rails/Django

**Neutral**:

- Go has excellent tooling (built-in testing, formatting, profiling)
