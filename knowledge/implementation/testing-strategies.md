# Testing Strategies

---

## Testing Levels

### Unit Tests

**Purpose**: Test individual functions, classes, or components in isolation.

**Characteristics**:

- Fast (milliseconds per test)
- No external dependencies (DB, network, filesystem — all mocked)
- High coverage (aim for 80%+ of business logic)
- Framework examples: Vitest, Jest, pytest, Go testing

**What to test**:

- Business logic and domain rules
- Edge cases and error conditions
- Input validation
- State changes

**What NOT to test**:

- Simple getters/setters
- Framework internals (React, Express, etc.)
- Configuration

### Integration Tests

**Purpose**: Test interactions between components — API + database, service + external API.

**Characteristics**:

- Moderate speed (seconds per test)
- Uses real or containerized dependencies (test DB, test containers)
- Covers critical paths through the system
- Framework examples: Supertest, Testcontainers, pytest + httpx

**What to test**:

- API endpoint behavior with real database
- Database query correctness
- External API integration (with mocked external service)
- Authentication and authorization flows

### End-to-End (E2E) Tests

**Purpose**: Test complete user journeys through the full system.

**Characteristics**:

- Slow (minutes for a suite)
- Uses real browser, real database, real API
- Covers critical user flows only
- Framework examples: Playwright, Cypress, Selenium

**What to test**:

- User registration → login → create resource → logout
- Checkout flow (add to cart → pay → confirmation)
- Admin workflow (login → manage → save)

### Contract Tests

**Purpose**: Verify that API providers and consumers agree on the contract.

**Characteristics**:

- Provider tests: verify API returns expected responses
- Consumer tests: verify client handles responses correctly
- Framework examples: Pact, Spring Cloud Contract

**What to test**:

- API endpoint shapes (status codes, response body, headers)
- Error response formats
- Consumer handles all response variants

---

## Test Coverage Targets

| Level                 | Coverage Target     | Notes                      |
| --------------------- | ------------------- | -------------------------- |
| Unit (business logic) | 90%+                | Core domain rules          |
| Unit (infrastructure) | 70%+                | Repositories, controllers  |
| Integration           | Key paths covered   | All critical API endpoints |
| E2E                   | Critical flows only | 5-10 key journeys          |
| Contract              | All API endpoints   | Provider + consumer        |

---

## Testing Anti-Patterns

- **Testing implementation details** — test behavior, not internal structure
- **Mocking everything** — integration tests need real dependencies
- **Flaky tests** — tests that sometimes pass/fail are worse than no tests
- **Too many E2E tests** — they're slow and brittle; prefer integration tests
- **No performance tests** — verify latencies before production
- **Ignoring the test pyramid** — too many E2E, not enough unit tests

---

## CI Pipeline Integration

```yaml
# Recommended CI stages
- name: Lint
  run: npm run lint

- name: Unit Tests
  run: npm run test:unit # Fast, no dependencies

- name: Integration Tests
  run: npm run test:integration # Requires test DB

- name: Build
  run: npm run build

- name: E2E Tests
  run: npm run test:e2e # Slower, full stack
```

---

## Related Knowledge

- `standards/models/validation/aes-test.md` — AES-TEST spec
- `knowledge/implementation/ci-cd-patterns.md`
