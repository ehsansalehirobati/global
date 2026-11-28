# SOCIAL_MEDIA_ARCHITECTURE

**Status:** DESIGNED — NOT IMPLEMENTED (no runtime service built or tested in this mission)
**Date:** 2026-11-28
**Related:** `SOCIAL_MEDIA_ECOSYSTEM.md`, `SOCIAL_MEDIA_REPOSITORY_CATALOG.md`,
`SOCIAL_MEDIA_PLATFORM_MATRIX.md`, `SOCIAL_MEDIA_SECURITY.md`, `SOCIAL_MEDIA_DEPLOYMENT.md`

> This document specifies a modular architecture for integrating social publishing, inbox,
> CRM, analytics and automation into GLOBAL. It does not claim any of these services are
> running. All live tests are BLOCKED pending credentials and infrastructure.

---

## 1. Design principles

1. **One capability, one owner.** Never run two publishing engines. Pick one primary.
2. **Publish ≠ message.** A platform that publishes posts usually does NOT grant DMs.
   Inbox/messaging is a separate capability with its own approvals and policies.
3. **Provider adapters, not special cases.** Every platform implements one interface.
4. **Tenant isolation everywhere.** Every row carries `workspace_id`; queries are scoped.
5. **Human approval by default** for public posts, paid campaigns, mass messages, sensitive replies.
6. **AGPL boundary.** AGPL services (Postiz/OpenPost/etc.) run as isolated services behind our
   API; we do not copy their code into GLOBAL core.
7. **Lightweight path first.** Shared PHP/WordPress hosting cannot run Docker/Redis/Temporal.
   Provide a native minimal path and reserve embedded services for capable hosts.

---

## 2. Layered view

```
┌──────────────────────────────────────────────────────────────────────────┐
│  Clients:  GLOBAL UI · CLI · MCP tools · REST · n8n · Webhooks            │
├──────────────────────────────────────────────────────────────────────────┤
│  Control plane:  AuthN/AuthZ · Workspace/Brand · RBAC · Audit · Rate limit │
├──────────────────────────────────────────────────────────────────────────┤
│  Core services                                                            │
│   Accounts & Token Vault   Content Studio   Scheduler/Queue   Publisher    │
│   Inbox Aggregator         Social CRM       Analytics Ingest   Event Bus   │
├──────────────────────────────────────────────────────────────────────────┤
│  Provider adapters (one per platform)                                     │
│   instagram · facebook_pages · whatsapp_business · telegram · youtube ...  │
├──────────────────────────────────────────────────────────────────────────┤
│  External official APIs (Meta Graph, Telegram Bot, YouTube, TikTok, ...)   │
└──────────────────────────────────────────────────────────────────────────┘
```

Embedded third-party services sit beside the core behind our API:

```
GLOBAL API ──► Publishing engine (EMBED: Postiz OR OpenPost)  ──► provider APIs
GLOBAL API ──► Inbox/CRM (EMBED: Chatwoot)                    ──► provider APIs
GLOBAL API ──► Automation (EMBED OPTIONAL: n8n)               ──► provider APIs
```

---

## 3. Core domain model (PostgreSQL)

| Table | Key columns | Purpose |
|-------|-------------|---------|
| `workspace` | id, name, plan | Tenant boundary |
| `brand` | id, workspace_id, name, voice_profile | Brand within tenant |
| `social_account` | id, workspace_id, brand_id, platform, external_id, display_name, status | Connected account |
| `provider_credential` | id, social_account_id, ciphertext, key_id, scopes, expires_at | Encrypted tokens |
| `media_asset` | id, workspace_id, kind, storage_key, width, height, duration | Media library |
| `content_item` | id, workspace_id, brand_id, title, campaign_id | Logical content |
| `content_variant` | id, content_item_id, platform, caption, hashtags, media_refs | Per-platform variant |
| `schedule` | id, variant_id, run_at, timezone, recurrence, status | Planned publish |
| `publish_job` | id, schedule_id, attempt, idempotency_key, state | Queue job |
| `publish_attempt` | id, job_id, http_status, provider_post_id, error, started_at | Attempt log |
| `conversation` | id, workspace_id, brand_id, platform, external_thread_id, assignee | Inbox thread |
| `message` | id, conversation_id, direction, author, body, media, sent_at | Message |
| `contact` | id, workspace_id, platform_ids, tags, consent | Social CRM |
| `lead` | id, contact_id, source, stage, score | Lead pipeline |
| `metric_snapshot` | id, social_account_id, metric, value, captured_at, estimated | Analytics |
| `audit_event` | id, workspace_id, actor, action, target, before, after, at | Audit |

**Idempotency:** `publish_job.idempotency_key = hash(account_id + variant_id + scheduled_slot)`.
A unique constraint prevents duplicate publishing. Retries reuse the same key.

---

## 4. Provider adapter interface

Every adapter (TypeScript) implements:

```ts
interface ProviderAdapter {
  readonly platform: PlatformId;

  // static facts from social/registry/platforms.json
  capabilities(): PlatformCapabilities;

  // auth
  getAuthorizeUrl(state: string, pkce: Pkce): string;
  exchangeCode(code: string, state: string): Promise<TokenSet>;
  refresh(token: TokenSet): Promise<TokenSet>;
  revoke(token: TokenSet): Promise<void>;

  // publishing
  validateMedia(variant: ContentVariant): ValidationResult; // size/ratio/duration limits
  publish(variant: ContentVariant, token: TokenSet): Promise<PublishResult>;
  getPublishStatus(providerPostId: string, token: TokenSet): Promise<PublishResult>;

  // engagement (optional per platform)
  listComments?(providerPostId: string, token: TokenSet): Promise<Comment[]>;
  replyComment?(commentId: string, body: string, token: TokenSet): Promise<Comment>;
  listMessages?(cursor?: string, token?: TokenSet): Promise<MessagePage>;
  sendMessage?(threadId: string, message: OutboundMessage, token: TokenSet): Promise<Message>;

  // analytics (optional per platform)
  getInsights?(params: InsightQuery, token: TokenSet): Promise<MetricSnapshot[]>;

  // webhooks
  verifyWebhook?(headers: Headers, rawBody: Buffer): boolean;
  parseWebhook?(headers: Headers, rawBody: Buffer): DomainEvent[];
}
```

Optional methods are absent where the platform's official API does not support them
(e.g., `sendMessage` is absent for youtube, pinterest, threads, tiktok). This keeps the
"publish ≠ message" rule structurally enforced, not just documented.

**Capability truth source:** `social/registry/platforms.json`. Adapters must load and honour it;
an adapter must never expose a method the registry marks `unsupported`.

---

## 5. Service responsibilities

- **Accounts & Token Vault** — OAuth start/callback, encrypted storage, health checks,
  expiry detection, reconnect prompts, scope inspection.
- **Content Studio** — drafts, per-platform variants, caption/hashtag generation (AI-assisted),
  translation, brand voice profiles, templates, media library, preview, bulk import.
- **Scheduler/Queue** — cron/queue workers, recurring content, timezone-aware slots,
  idempotent job creation, retry with backoff.
- **Publisher** — dispatches to the selected engine (EMBED) or native adapter; records
  attempts; prevents duplicates; surfaces failures.
- **Inbox Aggregator** — normalises conversations from Chatwoot (EMBED) or native adapters;
  assignment, notes, saved replies, AI drafts, human approval, tags, priority.
- **Social CRM** — contacts, segmentation, lead capture, attribution, follow-ups, export.
- **Analytics Ingest** — pulls only metrics the API exposes; marks `estimated`/`unavailable`
  explicitly; stores snapshots; builds reports.
- **Event Bus & Webhooks** — inbound verified webhooks → domain events; outbound webhooks
  to n8n/CRM; replay protection.

---

## 6. Integration strategy (decisions)

| Layer | Choice | Mode | Notes |
|-------|--------|------|-------|
| Publishing engine | Postiz **or** OpenPost (pick ONE) | EMBED | AGPL; isolated service |
| Inbox / Social CRM | Chatwoot | EMBED | Review LICENSE; isolate |
| Automation | n8n (optional) | EMBED_OPTIONAL | Fair-code; never mandatory |
| Telegram | Telegraf | ADOPT (library) | MIT |
| Meta (IG/FB/WhatsApp) | facebook-nodejs-business-sdk | ADOPT (library) | Official SDK |
| Architecture reference | PostSider, BrightBean | REFERENCE | Adapter + workspace patterns |
| Permissive reference | Mixpost | REFERENCE | MIT, older |

Full rationale and metadata: `SOCIAL_MEDIA_REPOSITORY_CATALOG.md` and
`social/registry/repositories.json`.

---

## 7. Autonomy & approval flow

```
AI draft ──► policy check ──► [low risk & authorized] ──► publish
                        └──► [otherwise] ──► human approval queue ──► publish
```

Autonomy levels (set per workspace/brand, never silently raised):
`draft_only` · `draft_and_request_approval` · `publish_approved` · `full_auto (explicit allowlist)`.

---

## 8. What is NOT built here

- No running API, worker, queue, database, or webhook endpoint.
- No provider credentials, app reviews, or business verifications.
- No embedded Postiz/OpenPost/Chatwoot/n8n deployment.
- No end-to-end publish/inbox/WhatsApp test (BLOCKED — see `SOCIAL_MEDIA_ECOSYSTEM.md`).
