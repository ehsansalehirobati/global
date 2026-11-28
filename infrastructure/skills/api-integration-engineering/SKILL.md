---
name: api-integration-engineering
description: External API integration engineering — contract-first design, client generation, retry/timeout/circuit breaker patterns, webhook handling, rate limit compliance, authentication (OAuth2, API keys, mTLS), and observability for third-party services.
---

# API Integration Engineering

**Scope**: Universal — robust integration with any external API.

## Contract-First Design

### 1. OpenAPI 3.1 Specification
- Obtain or author spec for every external API
- Store in `integrations/{provider}/openapi.yaml`
- Validate with `spectral` (linting rules)
- Version pin: `x-api-version: "2024-01-15"`

### 2. Client Generation
```bash
# TypeScript (frontend/backend)
npx @hey-api/openapi-ts -i openapi.yaml -o generated/client --client axios

# PHP
composer require php-http/guzzle7-adapter
# Use Jane PHP OpenAPI generator

# Python
pip install openapi-python-client
openapi-python-client generate --path openapi.yaml
```
- Commit generated clients to repo (vendor)
- Regenerate on spec version bump (CI check)

## Resilience Patterns

### Retry with Exponential Backoff
```typescript
// Config per integration
const retryConfig = {
  maxAttempts: 3,
  baseDelayMs: 500,
  maxDelayMs: 10000,
  retryableStatuses: [408, 429, 500, 502, 503, 504],
  retryableErrors: ["ECONNRESET", "ETIMEDOUT", "ENOTFOUND"]
};
```

### Circuit Breaker
- States: CLOSED → OPEN (failure threshold) → HALF_OPEN (test requests)
- Metrics: Failure rate, latency, timeout rate
- Libraries: `opossum` (Node), `hystrix` (Java), `gobreaker` (Go)

### Timeout Budgets
| Call Type | Timeout | Rationale |
|-----------|---------|-----------|
| User-facing (sync) | 3-5s | UX perception |
| Background (async) | 30-60s | Batch processing |
| Webhook delivery | 10s | Retry by sender |
| Health check | 2s | Fast failure detection |

## Authentication Patterns

### OAuth2 Client Credentials (Machine-to-Machine)
- Token caching with 5-min buffer before expiry
- Automatic refresh on 401
- Scope-per-integration (least privilege)

### API Keys
- Header: `Authorization: Bearer ${key}` or `X-API-Key: ${key}`
- Rotation: Generate new, overlap period, revoke old
- Storage: Encrypted at rest (Vault, AWS Secrets Manager, env)

### mTLS
- Client cert + key per environment
- CA bundle verification
- Automated cert renewal (cert-manager, smallstep)

## Webhook Handling
- **Verification**: Signature validation (HMAC-SHA256, Ed25519)
- **Idempotency**: `X-Webhook-Id` + deduplication table (24h TTL)
- **Processing**: Async queue (BullMQ, Laravel Queue) — ACK fast, process later
- **Retry**: Exponential backoff (1m, 5m, 15m, 1h, 6h, 24h)
- **Dead letter**: After max retries → alert + manual replay UI

## Rate Limit Compliance
- Read `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `Retry-After`
- Local token bucket mirroring remote limits
- Queue requests when approaching limit
- Alert on 429 responses (potential misconfig)

## Observability
- **Structured logs**: `integration`, `endpoint`, `duration_ms`, `status`, `retry_count`
- **Metrics**: Latency (p50/p95/p99), error rate, throughput, circuit breaker state
- **Tracing**: OpenTelemetry spans for each external call
- **Dashboard**: Per-integration health panel

## Integration Testing
- **Contract tests**: Pact / Schemathesis against spec
- **Mock servers**: WireMock, Prism, MSW for CI
- **Consumer-driven contracts**: Provider verifies against consumer expectations

## Deliverables
- `INTEGRATIONS.md` — catalog of all external APIs
- `integrations/{provider}/` — spec, generated client, config, tests
- `RESILIENCE_CONFIG.yaml` — retry, circuit breaker, timeout per integration
- `WEBHOOK_HANDLERS/` — verified, idempotent handlers
- `RATE_LIMIT_MAP.md` — limits, headers, compliance strategy

## When Invoked
Run when architecture requires external services (payments, email, SMS, maps, AI, etc.). Integrates with `backend-engineering` and `monitoring-backup-recovery`.