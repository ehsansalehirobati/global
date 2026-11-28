---
name: social-media-ecosystem
description: Multi-brand, multi-platform social media management for GLOBAL — publishing, scheduling, unified inbox, social CRM, analytics, automation and an approval-gated Social Media Manager agent across Instagram, WhatsApp Business, Telegram, Facebook, YouTube, TikTok, LinkedIn, X, Pinterest, Threads, Reddit, Discord, Bluesky, Mastodon and Google Business Profile. Official APIs only; no scraping; publish != DM.
---

# Social Media Ecosystem

**Status:** SPECIFICATION / SCAFFOLD — no runtime service in this repo.
**Canonical docs:** `docs/SOCIAL_MEDIA_ECOSYSTEM.md` and siblings.
**Machine registry:** `social/registry/platforms.json`, `social/registry/repositories.json`.

Load this skill when the task involves: connecting social accounts, drafting/scheduling/publishing
content, replying to comments/DMs, social CRM/leads, social analytics, cross-platform campaigns, or
automating social workflows.

## Non-negotiable rules

1. **Official APIs only.** No scraping, cookie/session hijacking, private endpoints, or unofficial
   WhatsApp Web automation. Unofficial tools may be studied but never used in production.
2. **Publish ≠ DM.** Publishing a post does not imply messaging. Only platforms/accounts with the
   official messaging API (and approvals) support DMs.
3. **Verify before claiming.** Never state a platform supports a capability, or that a post was
   published, unless it was verified against the live API and recorded.
4. **No fabricated metrics.** Report only metrics the API exposes; label `estimated`/`unavailable`.
5. **Approval gates by default** for public posts, paid campaigns, mass/WhatsApp messages and
   sensitive replies. Never raise agent autonomy silently.
6. **Consent & anti-spam.** Only message opted-in contacts; honour opt-out; respect rate limits
   and platform terms (esp. WhatsApp 24h window + approved templates).
7. **Secrets.** Tokens encrypted at rest; never in frontend/logs/git; least-privilege scopes.
8. **Isolation.** Never cross workspace/brand/tenant boundaries; audit every write.

## Capability truth source

Read `social/registry/platforms.json` before promising anything. Each platform lists auth, account
types, publishing, media, comments, DM, analytics, webhooks, rate limits, approval requirements,
token lifecycle and known limitations. If a field is `unsupported`, do not offer it; if `verify`,
re-check the current official docs before use.

## Recommended workflow

1. **Accounts** — check connection health and scopes; detect expired/revoked tokens → reconnect.
2. **Content** — draft per-platform variants; validate media (size/ratio/duration); preview.
3. **Approval** — submit public/paid/sensitive items to the approval queue.
4. **Publish** — schedule/publish approved items with an idempotency key; poll real status;
   retry transient failures with backoff; never duplicate.
5. **Engage** — route comments/DMs; classify intent; draft replies; escalate sensitive; human
   approval before sending where required.
6. **Analyze** — pull exposed metrics only; compare platforms/content; label gaps.
7. **Automate** — prefer native scheduling; use n8n templates only where an n8n host exists.

## Integration strategy (from architecture decision)

- Publishing engine: **embed ONE** of Postiz / OpenPost (AGPL — isolated service).
- Inbox/CRM: **embed Chatwoot** (verify LICENSE), integrate via API + webhooks.
- Automation: **n8n optional** (fair-code; never mandatory).
- Libraries: **Telegraf** (Telegram, MIT), **facebook-nodejs-business-sdk** (Meta, official).
- References: BrightBean, PostSider, TryPost, Mixpost.

## When blocked

If credentials, app reviews (Meta/TikTok/LinkedIn/X), business verification (WhatsApp), or a
Docker host with public webhooks are unavailable, report the task as **BLOCKED** with the exact
missing prerequisite. Do not simulate success or invent results.
