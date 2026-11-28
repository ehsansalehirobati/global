---
name: database-design
description: Database design and management — conceptual/logical/physical modeling, migrations, indexing strategy, query optimization, replication, backup, PITR, and multi-environment schema management for PostgreSQL, MySQL, SQLite, and SQL Server.
---

# Database Design

**Scope**: Universal — database engineering for web applications.

## Modeling Process

### 1. Conceptual (ERD)
- Entities, attributes, relationships (1:1, 1:N, M:N)
- Business rules, constraints, cardinality
- Tool: dbdiagram.io, Mermaid, DrawSQL
- Output: `CONCEPTUAL_ERD.md` / `erd.mermaid`

### 2. Logical (Normalized)
- 3NF minimum, BCNF where practical
- Surrogate keys (UUIDv7 / BIGSERIAL) for all entities
- Natural keys with unique constraints
- Enum tables for controlled vocabularies
- JSONB for flexible attributes (PostgreSQL)

### 3. Physical (Schema + Migrations)
```sql
-- Naming conventions
-- Tables: snake_case, plural (users, order_items)
-- Columns: snake_case (created_at, user_id)
-- PKs: id (uuid/bigint)
-- FKs: {singular}_id (user_id)
-- Indexes: idx_{table}_{columns} (idx_orders_user_id_status)
-- Unique: uq_{table}_{columns}
-- Checks: chk_{table}_{condition}

-- Audit columns on every table
created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
deleted_at TIMESTAMPTZ,  -- soft delete
created_by UUID REFERENCES users(id),
updated_by UUID REFERENCES users(id)
```

## Migration Strategy
- **Tool**: Prisma Migrate / Drizzle / Alembic / Laravel Migrations / Flyway
- **Naming**: `{timestamp}_{description}.sql` (e.g., `20240115120000_add_user_roles.sql`)
- **Reversible**: Every migration has `up` and `down`
- **Idempotent**: Safe to re-run (IF NOT EXISTS, IF EXISTS)
- **Review**: PR required, CI runs migrations on test DB

## Indexing Strategy
| Query Pattern | Index Type | Example |
|---------------|------------|---------|
| Equality filter | B-tree | `WHERE status = 'active'` |
| Range filter | B-tree | `WHERE created_at > '2024-01-01'` |
| Multi-column filter | Composite | `WHERE user_id = ? AND status = ?` → `(user_id, status)` |
| Sort + filter | Composite | `WHERE user_id = ? ORDER BY created_at DESC` → `(user_id, created_at DESC)` |
| Full-text search | GIN (pg_trgm) / FULLTEXT (MySQL) | `WHERE title ILIKE '%query%'` |
| JSONB containment | GIN | `WHERE metadata @> '{"key": "value"}'` |
| Geospatial | GiST / SP-GiST | `WHERE ST_DWithin(geom, point, 1000)` |

## Query Optimization
- `EXPLAIN ANALYZE` on slow queries
- Avoid `SELECT *` — specify columns
- Use CTEs for readability, not performance
- Materialized views for expensive aggregations (refresh via cron)
- Partition large tables by time (monthly) or tenant

## Replication & HA
- **Primary-Replica**: Async replicas for reads, sync for critical writes
- **Failover**: Patroni (PostgreSQL), Orchestrator (MySQL), managed (RDS, Cloud SQL)
- **Connection pooling**: PgBouncer (transaction mode), ProxySQL

## Backup & Recovery
| Strategy | RPO | RTO | Implementation |
|----------|-----|-----|----------------|
| Continuous archiving (WAL) | < 1s | Minutes | `pg_basebackup` + `wal-g` / `pgBackRest` |
| Logical dump (daily) | 24h | Hours | `pg_dump` / `mysqldump` compressed, encrypted |
| Point-in-time recovery (PITR) | < 1s | Minutes | WAL archive + base backup |
| Cross-region replica | < 1s | Minutes | Read replica in secondary region |

### Backup Verification
- Automated restore test weekly (staging)
- Checksum validation (`pg_verifybackup`)
- Encryption at rest (AES-256)
- Off-site storage (S3/GCS/Azure Blob with versioning)

## Multi-Environment Schema Management
- **Shared**: Single schema, `environment` column + RLS policies
- **Per-env databases**: `app_dev`, `app_staging`, `app_prod`
- **Migrations**: Run in order dev → staging → prod (gated)
- **Seed data**: Separate seeds per env (dev: faker, staging: anonymized prod subset)

## Deliverables
- `PHYSICAL_SCHEMA.sql` — complete DDL
- `MIGRATIONS/` — versioned, reversible migration files
- `INDEX_STRATEGY.md` — indexes with query rationale
- `BACKUP_PLAN.md` — schedules, retention, restore procedures
- `PITR_GUIDE.md` — step-by-step recovery

## When Invoked
Run after backend architecture. Schema feeds backend models, admin panel CRUD, and API contracts.