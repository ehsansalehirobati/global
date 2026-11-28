---
name: backend-engineering
description: Secure backend application engineering — API design (REST/GraphQL), input validation, error handling, rate limiting, caching, background jobs, file uploads, observability, and deployment-ready patterns for Node.js, PHP, Python, and serverless runtimes.
---

# Backend Engineering

**Scope**: Universal — production-grade backend services for web applications.

## API Design Standards

### REST (OpenAPI 3.1)
- Resource-oriented URLs: `GET /api/v1/users/{id}/orders`
- HTTP verbs: GET, POST, PUT, PATCH, DELETE
- Status codes: 200, 201, 204, 400, 401, 403, 404, 409, 422, 429, 500
- Pagination: `page[size]=20&page[number]=1` (JSON:API style)
- Filtering: `filter[status]=active&filter[created_at][gte]=2024-01-01`
- Sorting: `sort=-created_at,title`
- Includes: `include=author,comments` (sparse fieldsets)
- Versioning: URL path `/api/v1/`, header `Accept: application/vnd.api+json;version=1`

### GraphQL
- Schema-first with SDL
- Relay-style connections for pagination
- DataLoader for N+1 prevention
- Persisted queries for production
- Cost analysis for query depth/complexity limits

## Input Validation & Sanitization
- **Schema-first**: Zod (TS), Joi, or class-validator (NestJS) — define once, validate everywhere
- **Request body**: Validate against schema, return 422 with field-level errors
- **Query params**: Coerce types, validate enums, ranges
- **File uploads**: MIME type allowlist, size limits, virus scan (ClamAV), rename to UUID
- **SQL injection**: Parameterized queries only (Prisma, Knex, PDO) — never string concat
- **XSS prevention**: Output encoding per context (HTML, JS, CSS, URL)

## Error Handling
```typescript
// Standard error envelope
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Input validation failed",
    "details": [{ "field": "email", "code": "INVALID_EMAIL", "message": "Invalid email format" }],
    "requestId": "req_abc123"
  }
}
```
- Centralized error handler (catch-all)
- Structured logging with correlation IDs
- Never expose stack traces in production
- Map domain errors to HTTP status codes

## Security Hardening
- **Rate limiting**: Token bucket per IP/user (Redis-backed), configurable per route
- **CORS**: Explicit origin allowlist, credentials support
- **Helmet/CSP**: `Content-Security-Policy`, `X-Frame-Options`, `X-Content-Type-Options`
- **Authentication**: JWT (RS256) or session cookies (HttpOnly, Secure, SameSite=Strict)
- **Authorization**: RBAC/ABAC middleware on every route
- **Secrets**: Environment variables only, never in code, rotate via CI/CD

## Performance & Scalability
- **Caching**: Redis for fragments, HTTP cache headers (ETag, Cache-Control)
- **Database**: Connection pooling (PgBouncer), read replicas, query optimization
- **Background jobs**: BullMQ (Redis) / Laravel Queue / Celery — retry, backoff, dead letter
- **WebSockets**: Socket.io / ws with Redis adapter for horizontal scaling
- **Compression**: Brotli/gzip for responses > 1KB

## Observability
- **Logging**: Structured JSON (pino/winston), correlation IDs, log levels
- **Metrics**: Prometheus (latency, error rate, queue depth, DB pool)
- **Tracing**: OpenTelemetry (HTTP, DB, queue, external calls)
- **Health checks**: `/health/live`, `/health/ready` (DB, Redis, deps)

## Runtime-Specific Patterns

### Node.js (Fastify/NestJS)
- Fastify for performance, NestJS for structure
- TypeScript strict mode, `tsc --noEmit` in CI
- Prisma/Drizzle for type-safe DB access

### PHP 8.2+ (Laravel/Symfony)
- Strict types, PHPStan Level 8, Psalm
- Eloquent/Doctrine, migrations, seeders
- Octane/Swoole for high concurrency

### Python (FastAPI)
- Pydantic v2, async/await, dependency injection
- SQLAlchemy 2.0 async, Alembic migrations
- Uvicorn/Gunicorn workers

### Serverless (Vercel/Cloudflare/Netlify)
- Edge runtime compatible, no long-running connections
- KV/D1/R2 for storage, Cron triggers for jobs

## Deliverables
- `API_CONTRACT.openapi.yaml` / `schema.graphql`
- `BACKEND_ARCHITECTURE.md` — modules, data flow, security
- `VALIDATION_SCHEMAS/` — request/response schemas
- `ERROR_CODES.md` — complete error catalog
- `OBSERVABILITY_SETUP.md` — logging, metrics, tracing config

## When Invoked
Run after architecture selection. Provides API contracts to frontend and admin panel teams.