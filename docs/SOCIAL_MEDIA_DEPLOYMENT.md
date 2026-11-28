# SOCIAL_MEDIA_DEPLOYMENT

**Status:** DESIGNED — NOT DEPLOYED / NOT TESTED
**Scope:** hosting reality, deployment profiles, required services, webhooks, operations.

> Social media services need **persistent workers, a queue, scheduled jobs, a database, public
> HTTPS webhooks and reliable outbound connectivity**. Do not assume shared WordPress hosting can
> run this stack. Nothing here has been deployed in this mission.

---

## 1. Hosting compatibility (be honest before promising)

| Host type | Docker | Redis/Queue | Persistent workers | Public webhooks | Verdict |
|-----------|--------|-------------|--------------------|-----------------|---------|
| Shared WordPress/PHP (cPanel) | Usually no | No | No | Limited | **Cannot run the full stack.** Use native lightweight path or move to VPS. |
| cPanel Node.js app | No | No | Fragile (app restarts) | Possible via domain | Only minimal, low-volume native path. |
| VPS (root) | Yes | Yes | Yes | Yes | **Recommended** for EMBED services. |
| Managed containers (Fly/Railway/Render) | Yes | Managed | Yes | Yes | Good; watch costs + fair-code terms. |
| Local dev | Yes | Yes | Yes | via tunnel (ngrok/cloudflared) | Development only. |

**Rule:** EMBED (Postiz/OpenPost/Chatwoot/n8n) requires a Docker-capable host. On shared hosting,
either use the native minimal path or host the social stack elsewhere and connect via API/webhooks.

---

## 2. Environment profiles

- **local** — Docker Compose, PostgreSQL + Redis, tunnel for webhooks, seeded test data, mock adapters.
- **staging** — production-like, separate credentials, test social accounts, sandbox apps.
- **production** — managed Postgres, Redis, autoscaled workers, HTTPS webhooks, backups, monitoring.

Never share provider credentials across profiles. Never point staging webhooks at production apps.

---

## 3. Reference architecture (Docker Compose)

```yaml
# Illustrative only — NOT tested. Pin images and review licenses before use.
services:
  api:        { build: ./api,        depends_on: [db, redis] }
  worker:     { build: ./api, command: "node dist/worker.js", depends_on: [db, redis] }
  scheduler:  { build: ./api, command: "node dist/scheduler.js", depends_on: [db, redis] }
  db:         { image: postgres:16, environment: [POSTGRES_DB=social], volumes: ["pg:/var/lib/postgresql/data"] }
  redis:      { image: redis:7 }
  # EMBED (choose ONE publishing engine):
  postiz:     { image: ghcr.io/gitroomhq/postiz-app:<pin>, depends_on: [db, redis] }   # AGPL
  # inbox / CRM:
  chatwoot:   { image: chatwoot/chatwoot:<pin>, depends_on: [db, redis] }              # verify LICENSE
  # optional automation:
  n8n:        { image: n8nio/n8n:<pin> }                                               # fair-code
volumes: { pg: {} }
```

Pick **one** publishing engine. Do not run Postiz and OpenPost together.

---

## 4. Required configuration (env vars, no secrets committed)

```
DATABASE_URL=postgres://...
REDIS_URL=redis://...
TOKEN_ENCRYPTION_KEY=<32-byte base64>      # token vault
PUBLIC_WEBHOOK_BASE_URL=https://...        # must be public HTTPS
META_APP_ID= / META_APP_SECRET=
META_VERIFY_TOKEN=
TELEGRAM_BOT_TOKEN=
WHATSAPP_VERIFY_TOKEN= / WHATSAPP_APP_SECRET=
YOUTUBE_CLIENT_ID= / YOUTUBE_CLIENT_SECRET=
TIKTOK_CLIENT_KEY= / TIKTOK_CLIENT_SECRET=
LINKEDIN_CLIENT_ID= / LINKEDIN_CLIENT_SECRET=
X_CLIENT_ID= / X_CLIENT_SECRET=
PINTEREST_CLIENT_ID= / PINTEREST_CLIENT_SECRET=
THREADS_APP_ID= / THREADS_APP_SECRET=
DISCORD_BOT_TOKEN=
BLUESKY_IDENTIFIER= / BLUESKY_APP_PASSWORD=
MASTODON_INSTANCE= / MASTODON_CLIENT_ID= / MASTODON_CLIENT_SECRET=
GOOGLE_BUSINESS_CLIENT_ID= / GOOGLE_BUSINESS_CLIENT_SECRET=
```

All of the above are **user-supplied per machine** and must never be committed.

---

## 5. Webhooks

- Base URL must be **public HTTPS** with a valid certificate.
- Register per platform (Meta callback verify, Telegram `setWebhook`, etc.).
- Verify signatures (see `SOCIAL_MEDIA_SECURITY.md`), dedupe by event id, respond 2xx fast,
  process async.
- Local dev: expose via `cloudflared`/`ngrok`; never use production app secrets in dev.

---

## 6. Operations

- **Health checks**: `/healthz` (api), worker heartbeat, queue depth, scheduler last-tick.
- **Queue monitoring**: backlog, retry rate, dead-letter count; alert on thresholds.
- **Backups**: nightly DB dump + media storage snapshot; **restore test** monthly.
- **Media storage**: local volume for small scale; S3-compatible for production; never public
  write access; signed URLs.
- **Scaling**: workers scale horizontally; scheduler must be single-leader (lock in Redis/DB).
- **Logs/metrics**: structured logs + metrics; redact tokens.

---

## 7. Deployment readiness gates (per environment)

1. [ ] Host supports Docker + Redis + persistent workers + public HTTPS.
2. [ ] DB migration runs clean; rollback script exists.
3. [ ] Webhook signature verification enabled and tested.
4. [ ] Token vault key configured; no secrets in env files committed.
5. [ ] Backup + restore rehearsed.
6. [ ] Queue/worker health monitoring live.
7. [ ] License obligations reviewed (AGPL/fair-code/custom).
8. [ ] Smoke test: publish one post, receive one webhook, read one inbox message (test account).

Gates 8 requires credentials → currently **BLOCKED**.
