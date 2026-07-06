# Observability Patterns

---

## The Three Pillars

### 1. Logging

**Purpose**: Record discrete events in the system.

**Best Practices**:

- **Structured logging** — JSON format, not plain text
- **Correlation IDs** — pass `request_id` through all services
- **Log levels** — ERROR (action required), WARN (investigate soon), INFO (normal ops), DEBUG (troubleshooting)
- **Never log secrets** — no passwords, tokens, or PII

```json
{
  "timestamp": "2026-07-06T12:00:00.000Z",
  "level": "ERROR",
  "message": "Payment processing failed",
  "request_id": "req_abc123",
  "service": "payment-service",
  "duration_ms": 1523,
  "error_code": "PAYMENT_TIMEOUT",
  "user_id": "usr_456"
}
```

### 2. Metrics

**Purpose**: Measure system behavior over time.

**RED Method** (for services):
| Metric | What | Example |
|--------|------|---------|
| Rate | Requests per second | 150 req/s |
| Errors | Failed requests per second | 2 req/s (1.3% error rate) |
| Duration | Request latency | P50: 45ms, P95: 200ms, P99: 800ms |

**USE Method** (for resources):
| Metric | What | Example |
|--------|------|---------|
| Utilization | How busy is the resource | CPU: 65%, Memory: 72% |
| Saturation | How much extra work is queued | DB connection pool: 18/20 |
| Errors | How many errors | Disk errors: 0 |

### 3. Tracing

**Purpose**: Track a single request's path through distributed services.

**Best Practices**:

- Use OpenTelemetry for vendor-neutral instrumentation
- Trace every external request (HTTP, DB, queue, cache)
- Include baggage (user_id, tenant_id) for context
- Sample traces: 100% for high-value services, 1-10% for low-traffic

---

## Tooling Stack

| Category        | Options                                       |
| --------------- | --------------------------------------------- |
| Log aggregation | Grafana Loki, Elasticsearch + Kibana, Datadog |
| Metrics         | Prometheus + Grafana, Datadog, New Relic      |
| Tracing         | Jaeger, Tempo, Datadog APM                    |
| Alerting        | Alertmanager, PagerDuty, OpsGenie             |
| Dashboards      | Grafana, Datadog dashboards                   |

---

## Alerting Strategy

### Alert Severity Levels

| Level         | Response Time | Examples                                          |
| ------------- | ------------- | ------------------------------------------------- |
| P0 — Critical | 15 minutes    | Service down, data loss, security breach          |
| P1 — High     | 1 hour        | Feature degraded, high error rate                 |
| P2 — Medium   | 24 hours      | Performance degraded, non-critical component down |
| P3 — Low      | 1 week        | Warning signs, capacity planning                  |

### Alert Design Rules

1. Alert on symptoms, not causes — "P95 latency > 500ms" not "CPU > 80%"
2. Every alert must have a runbook (or be self-documenting)
3. Avoid alert fatigue — tune thresholds based on real incidents
4. Use Silence for known maintenance windows
5. Test alerts regularly (fire drills)

---

## Essential Dashboards

### Service Dashboard

- Request rate (per endpoint)
- Error rate (per endpoint and error code)
- Latency (P50, P95, P99)
- Active requests
- Database query count and duration

### Resource Dashboard

- CPU, memory, disk, network per instance
- Connection pool utilization
- GC activity (for JVM, Node.js)
- Disk I/O and network I/O

### Business Dashboard

- Active users
- Sign-ups / conversions
- Key business transactions (orders placed, payments processed)
- Revenue (if applicable)

---

## Related Knowledge

- `standards/models/operations/aes-deploy.md` — AES-DEPLOY spec
- `knowledge/implementation/ci-cd-patterns.md`
