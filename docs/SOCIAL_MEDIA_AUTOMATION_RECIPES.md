# SOCIAL_MEDIA_AUTOMATION_RECIPES

**Status:** TEMPLATES AUTHORED — NOT VALIDATED IN n8n / NOT EXECUTED
**Templates:** `templates/n8n/*.json` (valid JSON; n8n import + run NOT tested)
**Related:** `SOCIAL_MEDIA_ARCHITECTURE.md`, `SOCIAL_MEDIA_AGENT_GUIDE.md`

> Each recipe defines trigger, steps, guardrails and required credentials. None has been run.
> Importing a template into n8n and executing it against real accounts is required before
> calling it operational. n8n is **optional** — use native scheduling when n8n is unavailable.

---

## Recipe index

| ID | Recipe | Trigger | Approval | Status |
|----|--------|---------|----------|--------|
| R1 | RSS → social cross-post | Schedule / RSS poll | Yes (draft→approve) | NOT VALIDATED |
| R2 | Telegram lead capture → CRM | Bot message | No (capture only) | NOT VALIDATED |
| R3 | Instagram comment → AI reply draft → human approve | Webhook (comment) | Yes | NOT VALIDATED |
| R4 | WhatsApp approved-template broadcast | Manual / campaign | Yes + opt-in check | NOT VALIDATED |
| R5 | One-to-many cross-platform distribution | Manual | Yes | NOT VALIDATED |
| R6 | Weekly analytics digest | Cron (weekly) | No (read-only) | NOT VALIDATED |
| R7 | Failed-publish retry with backoff | Error event | No (system) | NOT VALIDATED |
| R8 | Long-form → Reels/Shorts brief | Manual | Yes (brief only) | NOT VALIDATED |

---

## R1 — RSS → social cross-post
- **Trigger:** schedule poller or n8n Schedule node every 30 min.
- **Steps:** fetch RSS → dedupe by GUID (store seen ids) → AI adapt caption per platform →
  create draft per target variant → **approval queue** → publish approved.
- **Guardrails:** dedupe store; max N posts/day; per-platform media validation; no republish.
- **Requires:** publishing engine API + AI model + target account tokens.

## R2 — Telegram lead capture → CRM
- **Trigger:** Telegram webhook (bot receives message / `/start` with deep-link payload).
- **Steps:** verify `secret_token` → parse `/start <campaign>` → upsert contact + lead source →
  optional saved reply → notify CRM.
- **Guardrails:** consent note; rate limit per user; no mass DM.
- **Requires:** Telegram bot token, public webhook, CRM API.

## R3 — Instagram comment → AI draft → human approve
- **Trigger:** Meta webhook `comments`.
- **Steps:** verify `X-Hub-Signature-256` → ignore own comments/spam → classify intent →
  AI draft reply → post to approval queue → on approve call IG reply API.
- **Guardrails:** never auto-reply to complaints/legal/medical; human approval mandatory;
  rate limit; log every action.
- **Requires:** IG professional account + `instagram_manage_comments` (App Review).

## R4 — WhatsApp approved-template broadcast
- **Trigger:** manual campaign (never unsolicited).
- **Steps:** load opted-in contacts → select **pre-approved** template → submit to Cloud API →
  track delivery/read → handle replies within 24h window.
- **Guardrails:** hard opt-in check; template must be approved; no bulk outside policy;
  respect messaging tiers.
- **Requires:** WhatsApp Cloud API, WABA, approved template, Business Verification.

## R5 — One-to-many cross-platform distribution
- **Trigger:** manual "publish everywhere".
- **Steps:** base content → per-platform variants (length, hashtags, media constraints) →
  preview → approve → publish to each adapter → collect statuses.
- **Guardrails:** per-platform validation; duplicate-publish prevention; partial-failure reporting.
- **Requires:** all target account tokens.

## R6 — Weekly analytics digest
- **Trigger:** cron weekly.
- **Steps:** pull only exposed metrics per platform → compute growth/engagement → build report →
  email/Slack.
- **Guardrails:** label `estimated`/`unavailable`; no fabricated numbers; read-only.
- **Requires:** analytics scopes per platform.

## R7 — Failed-publish retry with backoff
- **Trigger:** publish error event.
- **Steps:** classify error (transient vs permanent) → retry transient with exponential backoff +
  jitter → dead-letter after max attempts → alert.
- **Guardrails:** same idempotency key (no duplicates); cap attempts.
- **Requires:** queue + publish engine.

## R8 — Long-form → Reels/Shorts brief
- **Trigger:** manual.
- **Steps:** summarise long content → generate hook/script/shot list → call GLOBAL Visual AI engine
  for assets → produce vertical ≤60s brief → approval → schedule.
- **Guardrails:** human approval; platform duration/ratio limits; rights check on media.
- **Requires:** AI/visual engine, target account tokens.

---

## Template contract (for `templates/n8n/*.json`)

Each template:
- is importable n8n JSON (`nodes`, `connections`),
- contains **no credentials** (n8n credential references are placeholders),
- documents required credentials in a `meta`/sticky note,
- is JSON-validated in CI (`social/validate-social-artifacts.ps1`).

Importing and running each template inside n8n, then executing against a test account, is
**required** before it may be called operational — currently BLOCKED (no n8n instance, no creds).
