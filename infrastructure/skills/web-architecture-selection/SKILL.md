---
name: web-architecture-selection
description: Technology stack and architecture selection based on researched requirements — frontend framework, backend runtime, database, hosting model, CI/CD, and integration patterns with trade-off analysis.
---

# Web Architecture Selection

**Scope**: Universal — selects complete technology stack from researched requirements.

## Selection Framework

### 1. Frontend Architecture
| Requirement | Recommended Stack | Rationale |
|-------------|-------------------|-----------|
| Static/simple | HTML/CSS/JS + Vite | Zero runtime, fastest TTFB |
| Interactive SPA | React + Vite + TypeScript | Ecosystem, hiring, tooling |
| SSR/SEO-critical | Next.js (App Router) | Built-in SSR, ISR, image optimization |
| Multi-page app | Astro + Islands | Partial hydration, performance |
| Real-time/collaborative | React + Socket.io/SSE | WebSocket abstraction |

### 2. Backend Architecture
| Requirement | Recommended Stack | Rationale |
|-------------|-------------------|-----------|
| Simple CRUD | Node.js + Fastify/Express | Fast, TypeScript-native |
| Complex domain | NestJS + Prisma | Modular, DI, type-safe ORM |
| Serverless | Vercel/Cloudflare Workers | Zero ops, edge deployment |
| PHP shared hosting | PHP 8.2+ + Laravel/Symfony | Native shared hosting support |
| Python/ML | FastAPI + SQLAlchemy | Async, OpenAPI native |

### 3. Database Selection
| Workload | Database | Notes |
|----------|----------|-------|
| Relational, ACID | PostgreSQL | Best for complex queries, JSON support |
| Simple relational | MySQL/MariaDB | Wide shared hosting support |
| Embedded/local | SQLite + Turso/libSQL | Zero-config, file-based |
| Document/NoSQL | MongoDB | Flexible schema, horizontal scale |

### 4. Hosting Model
| Constraint | Model | Trade-offs |
|------------|-------|------------|
| Shared hosting (primary) | Static export + PHP/Node CGI | Limited runtime, file-based deploys |
| VPS/Cloud VM | Docker + reverse proxy | Full control, ops burden |
| Serverless/Edge | Vercel/Netlify/Cloudflare | Auto-scale, vendor lock-in |
| Container | Kubernetes/ECS | Scalable, complex |

### 5. Integration Patterns
- REST APIs with OpenAPI 3.1 contracts
- GraphQL for complex queries
- WebSockets/SSE for real-time
- Message queues (Redis, RabbitMQ) for async
- Event-driven with webhooks

## Decision Process
1. Score each option against constraints (weighted matrix)
2. Document trade-offs in ADR
3. Select stack with highest score
4. Prototype critical path (PoC if needed)
5. Commit to `ARCHITECTURE.md` with rationale

## Deliverables
- `ARCHITECTURE.md` — selected stack with rationale
- `TECH_STACK.md` — versions, tools, versions
- `DEPLOYMENT_MODEL.md` — hosting, CI/CD, environments
- `INTEGRATION_PATTERNS.md` — API contracts, events, queues

## When Invoked
Run after `web-requirements-research` completes. Output feeds all downstream skills.