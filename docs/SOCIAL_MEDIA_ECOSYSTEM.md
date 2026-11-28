# SOCIAL_MEDIA_ECOSYSTEM

**Status:** DOCUMENTED + SCAFFOLDED — NO RUNTIME SERVICE, NO LIVE TESTS
**Date:** 2026-11-28
**Canonical repo:** https://github.com/ehsansalehirobati/global

> This is the umbrella document for the social media management, publishing, inbox, CRM,
> analytics and automation expansion of GLOBAL. It defines scope, decisions, artifacts and —
> importantly — exactly what is **not** working yet.

---

## 1. What this adds to GLOBAL

A modular design and reusable artifacts so GLOBAL agents can manage multiple brands/accounts/
workspaces across Instagram, WhatsApp Business, Telegram, Facebook, YouTube, TikTok, LinkedIn, X,
Pinterest, Threads, Reddit, Discord, Bluesky, Mastodon and Google Business Profile — with:

- **Publishing** (schedule, publish, retry, dedupe) via a **single** embedded engine.
- **Unified inbox + Social CRM** via an embedded inbox service.
- **Analytics** limited to metrics each API actually exposes.
- **Automation** via optional n8n templates or native scheduling.
- **A Social Media Manager agent** with explicit approval gates.

---

## 2. Architecture decisions (summary)

| Layer | Decision | Mode |
|-------|----------|------|
| Publishing engine | Postiz **or** OpenPost (choose ONE) | EMBED |
| Inbox / Social CRM | Chatwoot | EMBED |
| Automation | n8n | EMBED_OPTIONAL |
| Telegram | Telegraf | ADOPT (library) |
| Meta (IG/FB/WhatsApp) | facebook-nodejs-business-sdk | ADOPT (library) |
| References | BrightBean, PostSider, TryPost, Mixpost | REFERENCE |

Details: `SOCIAL_MEDIA_REPOSITORY_CATALOG.md`, `social/registry/repositories.json`.
No repository was installed or tested; the choices are metadata/architecture-based proposals.

---

## 3. Artifacts delivered

**Docs (this folder):**
- `SOCIAL_MEDIA_ECOSYSTEM.md` (this)
- `SOCIAL_MEDIA_REPOSITORY_CATALOG.md`
- `SOCIAL_MEDIA_PLATFORM_MATRIX.md`
- `SOCIAL_MEDIA_ARCHITECTURE.md`
- `SOCIAL_MEDIA_SECURITY.md`
- `SOCIAL_MEDIA_DEPLOYMENT.md`
- `SOCIAL_MEDIA_AUTOMATION_RECIPES.md`
- `SOCIAL_MEDIA_AGENT_GUIDE.md`

**Machine-readable registry (`social/registry/`):**
- `platforms.json` (16 platforms, full capability fields)
- `repositories.json` (10 candidates, metadata + verdicts)

**Reusable GLOBAL assets:**
- Skill: `infrastructure/skills/social-media-ecosystem/SKILL.md`
- Commands: `social-accounts`, `social-publish`, `social-inbox`, `social-analytics`
- n8n templates: `templates/n8n/*.json` (JSON-valid, not run)
- Optional MCP snippet: `config-templates/mcp-social.optional.jsonc` (not enabled)
- Validator: `social/validate-social-artifacts.ps1`

---

## 4. Capability status (honest)

| Item | Status |
|------|--------|
| Repository review (10 repos) | DONE (metadata only) |
| Platform capability matrix (16) | DOCUMENTED (official docs; not live-tested) |
| Architecture / security / deployment / recipes / agent guide | DOCUMENTED |
| Skill + commands + registry + templates | CREATED |
| Artifact validation (JSON/schema/secret-scan) | RUN via validator |
| Publishing E2E test in a test account | **BLOCKED** — no credentials/app review |
| Telegram bot workflow test | **BLOCKED** — no bot token |
| WhatsApp Cloud API + webhook validation | **BLOCKED** — no WABA/verification |
| Unified inbox integration test | **BLOCKED** — no Chatwoot deploy + creds |
| MCP tools live test | **BLOCKED** — no running service |
| n8n templates validated in n8n | **NOT VALIDATED** — no n8n instance |
| Third-party installs (Postiz/OpenPost/Chatwoot/n8n) | NOT DONE — requires Docker host + approvals |

**Nothing above is claimed as operational.** Runtime items are blocked by external prerequisites
(credentials, app reviews, public webhooks, Docker host), not by missing code in this repo.

---

## 5. Required credentials / approvals (to unblock)

- Meta app + App Review + Business Verification (Instagram/Facebook/WhatsApp).
- Instagram professional accounts linked to a Facebook Page; `instagram_manage_messages` for DM.
- WhatsApp Business Account, verified number, approved templates, opt-in records.
- Telegram bot token (BotFather); bot admin in target channels.
- Google Cloud project + OAuth (YouTube, Google Business Profile access request).
- TikTok app audit; LinkedIn Marketing Developer Platform; X paid tier; Pinterest/Threads/Reddit apps.
- A Docker-capable host with PostgreSQL + Redis + public HTTPS for webhooks.
- Choice + controlled install of ONE publishing engine and Chatwoot.

---

## 6. Recommended next steps (in order)

1. Choose publishing engine (Postiz vs OpenPost) after a controlled Docker smoke test.
2. Deploy Chatwoot on a Docker host; wire API + webhooks; review its LICENSE.
3. Implement the token vault and provider-adapter interface (see architecture).
4. Start with **Telegram** (fastest to test with a bot token) and **one** Meta property.
5. Add MCP tools incrementally; keep write tools approval-gated and audited.
6. Re-run `social/validate-social-artifacts.ps1` and add real integration tests as creds arrive.

---

## 7. Guardrails carried from GLOBAL

- No secrets in git; tokens encrypted at rest; least-privilege scopes.
- Tenant isolation; RBAC; audit logs; rate limits; webhook signature verification.
- Official APIs only — no scraping, fake engagement, spam or session hijacking.
- Never raise agent autonomy silently; human approval for public/paid/sensitive actions.
