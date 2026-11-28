# SOCIAL_MEDIA_SECURITY

**Status:** REQUIREMENTS DEFINED — NOT IMPLEMENTED / NOT AUDITED
**Scope:** security, compliance and reliability controls for the social media ecosystem.

> These are mandatory requirements for any implementation. No control below has been
> implemented or penetration-tested in this repository; treat as a design contract.

---

## 1. Credential & token handling

- **Encrypt provider tokens at rest.** AES-256-GCM with a key from a KMS or `*_KEY` env var
  (never hardcoded). Store `ciphertext`, `iv`, `key_id`; rotate keys with re-wrap.
- **Never expose tokens in frontend code**, logs, error messages, analytics, or URLs.
- **Least-privilege OAuth scopes** — request only what a feature needs; document scopes in
  `social/registry/platforms.json` (`required_scopes`).
- **OAuth hardening** — `state` (CSRF) + PKCE where supported; validate redirect URI allowlist.
- **Token lifecycle** — track `expires_at`; refresh proactively; detect revoked tokens and mark
  the account `needs_reconnect`; provide revoke flow.
- **Secrets at rest in the repo** — none. Secrets live in env/secret store; CI runs a secret
  scanner (see `tests` and repo `.gitignore`); `.env*` never committed.

## 2. Authorization & tenant isolation

- **RBAC**: roles (`owner`, `admin`, `editor`, `approver`, `analyst`, `viewer`) with explicit
  capability checks on every write.
- **Tenant isolation**: every table carries `workspace_id`; every query is scoped; cross-workspace
  access is a hard 403. Include a test that attempts cross-tenant reads and must fail.
- **Account-level access control**: a user may be limited to specific `social_account` rows.
- **Scoped API keys**: keys are workspace-scoped, permission-scoped, expiring, revocable, and
  hashed at rest. MCP tools inherit the caller's scopes.

## 3. Webhooks & replay protection

| Platform | Signature mechanism |
|----------|---------------------|
| Meta (IG/FB/WhatsApp) | `X-Hub-Signature-256` HMAC-SHA256 with app secret; verify raw body |
| Telegram | `secret_token` header on `setWebhook`; compare constant-time |
| n8n / internal | HMAC-SHA256 + timestamp |
| Google Pub/Sub | JWT bearer verification |

- Use **constant-time comparison**; reject on mismatch.
- **Replay protection**: reject events older than a small window; dedupe by event id.
- **Verify before parse**: read the raw body for signature checks, not re-serialised JSON.
- Respond `2xx` quickly; process asynchronously; idempotent handlers.

## 4. Publishing & messaging safety

- **Idempotency** key per (account, variant, slot) with a DB unique constraint → prevents
  duplicate publishing on retries.
- **Retry** with exponential backoff + jitter; cap attempts; dead-letter queue; surface failures.
- **Rate limiting** per platform and per tenant (respect documented platform limits).
- **Approval gate** default for: public posts, paid campaigns, mass messages, sensitive replies.
- **No scraping**, no fake engagement, no session hijacking, no unofficial WhatsApp automation,
  no private endpoints. Official APIs only.
- **Consent/opt-in**: store opt-in records; honour opt-out immediately; WhatsApp templates only
  outside the 24-hour window; no unsolicited bulk messaging.

## 5. Audit & observability

- **Append-only audit log** for every publish, message send, credential change, permission change:
  actor, action, target, before/after, timestamp, request id.
- Structured logs with secrets redacted; correlation IDs across API → worker → provider.
- Alerts: auth failures, webhook signature failures, queue backlog, repeated publish failures.

## 6. Licensing & compliance

- **AGPL services** (Postiz/OpenPost/BrightBean/PostSider/TryPost): run as isolated services;
  if users interact over a network, offer the corresponding source of that service; disclose
  modifications. Keep the AGPL boundary at the service edge.
- **n8n**: Sustainable Use License — review restrictions on hosting/reselling.
- **Chatwoot / Meta SDK**: read the actual LICENSE file (GitHub reports NOASSERTION).
- **Data protection**: minimise stored personal data; define retention; support deletion requests.

## 7. CI / pre-commit gates (required)

1. Secret scan (no keys/tokens in diff).
2. Dependency audit (npm/pip/bundler) — block on high/critical.
3. License check for new dependencies.
4. Unit tests incl. cross-tenant isolation test and webhook-signature tests.
5. Lint/typecheck.

## 8. Prohibited

- Committing provider tokens, app secrets, cookies or session dumps.
- Frontend calls to provider APIs with embedded secrets.
- Bypassing app review, rate limits, or platform terms.
- "Tested" claims without evidence; capability claims for untested platforms.
