# SOCIAL_MEDIA_REPOSITORY_CATALOG

**Status:** REVIEWED (metadata) — NOT INSTALLED / NOT INTEGRATED
**Source of truth (machine-readable):** `social/registry/repositories.json`
**Inspection method:** GitHub REST API (`gh api`) on 2026-11-28 — license, archived flag,
last push, stars, open issues, latest release. **No local clone, install, license-text audit,
CVE scan or test run was performed.**

> Verdicts below are architecture/metadata-based proposals. Each must pass the
> re-validation checklist in §3 before any production use.

---

## 1. Candidate matrix (as of 2026-11-28)

| # | Repository | Lang | License (reported) | ★ | Open issues | Last push | Latest release | Verdict |
|---|------------|------|--------------------|---|-------------|-----------|----------------|---------|
| 1 | `gitroomhq/postiz-app` | TS | AGPL-3.0 | 42,563 | 203 | 2026-11-27 | v2.26.0 (2026-11-13) | **EMBED** (primary candidate) |
| 2 | `brightbeanxyz/brightbean-studio` | Python | AGPL-3.0 | 2,682 | 63 | 2026-11-17 | none | REFERENCE |
| 3 | `lumizone/postsider` | TS | AGPL-3.0 | 26 | 13 | 2026-11-21 | v1.2.0 (2026-09-09) | REFERENCE |
| 4 | `getopenpost/openpost` | TS | AGPL-3.0 | 974 | 0 | 2026-11-27 | v7.42.5 (2026-11-22) | **EMBED** (primary candidate) |
| 5 | `trypostit/trypost` | PHP | AGPL-3.0 | 1,570 | 69 | 2026-11-28 | v2.1.0 (2026-11-19) | REFERENCE |
| 6 | `inovector/mixpost` | Vue/PHP | MIT | 3,971 | 35 | 2026-03-16 | 2.6.0 (2026-03-16) | REFERENCE |
| 7 | `chatwoot/chatwoot` | Ruby | NOASSERTION | 40,706 | 1,654 | 2026-11-28 | v4.20.2 (2026-11-28) | **EMBED** (inbox/CRM) |
| 8 | `n8n-io/n8n` | TS | NOASSERTION (fair-code) | 212,357 | 1,297 | 2026-11-28 | n8n@2.49.8 (2026-11-27) | EMBED_OPTIONAL |
| 9 | `facebook/facebook-nodejs-business-sdk` | JS | NOASSERTION (Meta SDK) | 627 | 80 | 2026-11-19 | v27.0.0 (2026-11-19) | **ADOPT** (library) |
| 10 | `telegraf/telegraf` | TS | MIT | 9,216 | 74 | 2026-11-27 | v4.16.3 (2024-02-29) | **ADOPT** (library) |

**Verdict meaning:** ADOPT = add as a dependency/library · EMBED = run as a separate
isolated service · EMBED_OPTIONAL = optional service, never mandatory · EXTEND = reuse
selected modules · REFERENCE = pattern/UX reference only · REJECT = unsuitable.

---

## 2. Decision rationale

### 2.1 Publishing engine — pick ONE: Postiz **or** OpenPost
Both are very active, TypeScript, AGPL-3.0, self-hostable, and expose APIs. Running both
violates "one capability, one owner". Choose after a controlled Docker install + smoke test:

- **Postiz** — larger community/ecosystem, frequent releases (v2.26.0). Default choice for maturity.
- **OpenPost** — explicit API/SDK/CLI/MCP/n8n surface (v7.x), Docker; strong if MCP/n8n
  integration is the top priority.

**Action:** controlled install comparison → pick one → document the choice here.

### 2.2 Inbox / Social CRM — Chatwoot (**EMBED**)
Chatwoot is the de-facto open-source unified inbox (WhatsApp, IG/FB messaging, Telegram,
email, web chat) with assignment, labels, automation, webhooks, support analytics and API.
License field is **NOASSERTION** → review LICENSE (community vs enterprise terms) before
commercial use. Run isolated; integrate via API + webhooks. Map `conversation`/`contact`
to our CRM.

### 2.3 Automation — n8n (**EMBED_OPTIONAL**)
Powerful 400+ integration orchestrator, but fair-code (Sustainable Use License), not OSI,
with restrictions on hosting/reselling as a service, and heavy infra. Keep optional;
ship versioned workflow templates; do not make it a hard dependency.

### 2.4 Libraries — Telegraf + Meta Business SDK (**ADOPT**)
- **Telegraf** (MIT) for the Telegram bot module. Note: last tagged release 2024 despite
  active commits → pin a commit if npm lags.
- **facebook-nodejs-business-sdk** (official) inside the Meta adapter for Instagram,
  Facebook Pages and WhatsApp Cloud API. Pin v27.

### 2.5 References — BrightBean, PostSider, TryPost, Mixpost
- **BrightBean Studio** — multi-workspace/agency + inbox UX reference (Python, no releases yet).
- **PostSider** — provider-adapter + MCP + encrypted-credential + Temporal reference;
  small (26★) so reference only, not a production dependency.
- **TryPost** — Laravel/PHP with MCP; use only if a PHP deployment profile is chosen.
- **Mixpost** — MIT (most permissive) but older activity; good for a Laravel-only stack or
  commercial-friendly reference.

### 2.6 No REJECT verdicts
None of the ten were archived or clearly abandoned. `mixpost` is the least recently released
(2026-03) but not abandoned.

---

## 3. Re-validation checklist (required before ANY integration)

For each repository chosen for ADOPT/EMBED:

1. [ ] `git clone` and pin a commit/tag.
2. [ ] Read the **full LICENSE** (not just the GitHub field). Confirm commercial + network
       (AGPL) obligations; for Chatwoot/n8n/Meta SDK confirm custom terms.
3. [ ] Dependency audit (`npm audit` / `pip-audit` / `bundle-audit`) and SBOM.
4. [ ] Review GitHub Security Advisories and recent security-issue history.
5. [ ] Verify supported platforms against the **current official API docs** (not READMEs).
6. [ ] Controlled local install (Docker) + smoke tests.
7. [ ] Measure resource footprint (RAM/CPU/DB/queue) against the target host.
8. [ ] Confirm it does not duplicate a capability already owned elsewhere.
9. [ ] Record the decision and evidence in the Global repo.

---

## 4. License cautions (summary)

| License | Projects | Key obligation / caution |
|---------|----------|--------------------------|
| AGPL-3.0 | Postiz, OpenPost, BrightBean, PostSider, TryPost | Network use = must offer corresponding source of *that service*; keep as isolated service; modifications disclosed. |
| MIT | Mixpost, Telegraf | Permissive; keep copyright notice. Mixpost Pro add-ons may be separately licensed. |
| NOASSERTION | Chatwoot, n8n, Meta SDK | **Read LICENSE**: Chatwoot community/enterprise terms; n8n Sustainable Use License (hosting/resale limits); Meta Platform SDK license. |

---

## 5. Current status

- Repositories **reviewed by metadata only**. No clone, install, or test performed.
- No third-party service is running inside GLOBAL.
- Integration decisions are proposals pending the §3 checklist and credentials.
