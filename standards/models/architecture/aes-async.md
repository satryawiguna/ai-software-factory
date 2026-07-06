# AES-ASYNC: Async/Event API Specification

Version: 1.0.0

Status: Draft

---

# Overview

AES-ASYNC defines the required structure, metadata, engineering objects, quality criteria, and relationships for Async/Event API Specification artifacts within the AI Software Factory.

Every Async API Specification produced within ASF must conform to this specification.

---

# Purpose

The Async API Specification artifact exists to:

- Define event-driven contracts between system components that communicate asynchronously.
- Document message schemas, channels, topics, and delivery guarantees.
- Ensure consistency in event naming, payload structure, and error handling.
- Provide the foundation for event-driven architecture implementation.

---

# Ownership

| Role                   | Responsibility |
| ---------------------- | -------------- |
| **API Architect**      | Primary owner  |
| **Solution Architect** | Reviewer       |
| **Backend Lead**       | Consumer       |

---

# Required Metadata

```yaml
---
asf_artifact:
  name: "[Project Name] — Async API Specification"
  version: "1.0.0-draft.1"
  status: "Draft"
  specification: "AES-ASYNC v1.0.0"
  owner: "API Architect"
  reviewers:
    - "Solution Architect"
    - "Backend Lead"
  consumers:
    - "Backend Lead"
    - "DevOps Lead"
  created: "YYYY-MM-DD"
  updated: "YYYY-MM-DD"
  dependencies:
    - "Architecture Document (AES-ARCH)"
  related_artifacts:
    - "API Specification (AES-API)"
  quality_gate: "Gate 5 — API Review"
---
```

---

# Required Sections

## 1. Event Design Principles

Define conventions for event-driven communication.

Must include:

- **Naming conventions**: Event names (past tense: `OrderCreated`, `PaymentReceived`)
- **Event format**: CloudEvents standard or custom envelope
- **Serialization**: JSON, Avro, Protocol Buffers
- **Schema registry**: How schemas are versioned and governed

## 2. Channels / Topics

Define all communication channels.

Each channel must include:

- **Name**: Channel identifier (e.g., `orders`, `payments`, `notifications`)
- **Type**: Message queue, pub/sub topic, event stream
- **Technology**: Kafka topic, RabbitMQ exchange, SQS queue, SNS topic, etc.
- **Delivery guarantee**: At-most-once, at-least-once, exactly-once
- **Retention**: Message retention policy
- **Partitioning**: Partition key strategy (if applicable)

## 3. Event Catalog

Define all events published to each channel.

Each event must include:

- **Name**: Past-tense event name (e.g., `OrderPlaced`)
- **Channel**: Which channel this event is published to
- **Description**: What this event represents
- **Schema**: Full payload schema (fields, types, required/optional)
- **Publishing service**: Which service publishes this event
- **Subscribing services**: Which services consume this event
- **Example**: Representative event payload

## 4. Delivery Guarantees & Error Handling

Define reliability and failure handling.

Must include:

- **Retry policy**: Retry schedule, max attempts, backoff strategy
- **Dead letter queue (DLQ)**: Where failed messages go
- **Idempotency**: How consumers handle duplicate messages
- **Ordering guarantees**: Whether message order is preserved
- **Error response format**: How consumers report processing failures

---

# Optional Sections

| Section                          | When to Include                                     |
| -------------------------------- | --------------------------------------------------- |
| **Saga / Choreography Patterns** | When implementing distributed transactions          |
| **Event Sourcing**               | When events are the source of truth                 |
| **Stream Processing**            | When events are aggregated or transformed in-flight |

---

# Engineering Objects

| Object            | Fields                                                                  |
| ----------------- | ----------------------------------------------------------------------- |
| **Channel**       | Name, Type, Technology, DeliveryGuarantee, Retention, PartitionKey      |
| **Event**         | Name, Channel, Description, Schema[], Publisher, Subscribers[], Example |
| **MessageSchema** | Name, Type, Properties[], Required[], Description                       |

---

# Quality Gate Criteria

| Dimension        | Criteria                                                        |
| ---------------- | --------------------------------------------------------------- |
| **Completeness** | All channels and events are defined                             |
| **Consistency**  | Event naming is consistent; payloads follow defined conventions |
| **Reliability**  | Delivery guarantees, retry policy, and DLQ are documented       |
| **Traceability** | Events map to architecture components                           |

---

# Downstream Consumers

| Role         | Artifact Produced             |
| ------------ | ----------------------------- |
| Backend Lead | Backend Implementation Plan   |
| DevOps Lead  | Deployment Guide (AES-DEPLOY) |

---

# Related Documents

- `templates/AsyncAPI-Specification.md` — Template
- `schemas/aes-async.schema.json` — Machine-validatable schema
- `knowledge/api/async-patterns.md` — Event-driven patterns
