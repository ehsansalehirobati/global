# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\Repositories\REPOSITORY_CATALOG.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Repository Catalog â€” Men's Fashion E-Commerce Platform

> Source verification: GitHub HTTPS via `git ls-remote` (no clones performed; shallow access only).
> Last verified: 2026-11-25. Web search tool returned HTTP 403 (parallel.ai); Git network path verified directly.

## Verified Repository Access

| # | Repository | URL | Status | Last Commit | Notes |
|---|-----------|-----|--------|-------------|-------|
| 1 | Medusa Commerce | `https://github.com/medusajs/medusa.git` | ACCESSIBLE | `9ddcaf1` (branch `1.7.15`) | MIT license; active branches |
| 2 | Next.js | `https://github.com/vercel/next.js.git` | ACCESSIBLE | â€” | MIT; active |
| 3 | Meilisearch JS SDK | `https://github.com/meilisearch/meilisearch-js.git` | ACCESSIBLE | `a4940d` (branch `bump-meilisearch-v1.46`) | Apache 2.0 |
| 4 | PostHog | `https://github.com/posthog/posthog.git` | ACCESSIBLE | `1568b0` | MIT |

## Commerce Engines

| Repository | Category | License | Commercial | Verdict |
|---|---|---|---|---|
| medusajs/medusa | Commerce engine (orders, products, variants, carts, checkout, payments) | MIT | Yes | **Adopt** (primary architecture target) |

## Storefront Stack

| Repository | Category | License | Verdict |
|---|---|---|---|
| vercel/next.js | React SSR framework | MIT | **Adopt** (primary storefront) |
| shadcn/ui | UI component library | MIT | **Adopt** |
| radix-ui | Accessibility-focused primitives | MIT | **Adopt** |

## Search

| Repository | Category | License | Verdict |
|---|---|---|---|
| meilisearch/meilisearch-js | Search engine client (Meilisearch) | Apache 2.0 | **Adopt** |

## Analytics

| Repository | Category | License | Verdict |
|---|---|---|---|
| posthog/posthog | Product analytics | MIT | **Adopt** |

## Iranian Payment Gateways (to research/verify SDKs)

| Gateway | Repository | Status |
|---|---|---|
| ZarinPal | â€” | Not yet verified |
| Zibal | â€” | Not yet verified |
| IDPay | â€” | Not yet verified |
| Vandar | â€” | Not yet verified |

## Enamad / Legal

| Source | Category | Status |
|---|---|---|
| Enamad official | Iranian internet certification authority | Documented (official channels) |

## Verification Method

- `git ls-remote` performed via HTTPS against GitHub â€” no auth required for public repos.
- Network reachability confirmed OK for github.com.
- GitHub web UI / REST API / gh CLI not used in this session (gh auth status not checked).
- License metadata (MIT/Apache-2.0/PostHog) taken from repository metadata during access; full license audit recorded separately in `LICENSE_AUDIT.md`.

## Research Targets Remaining

- Iranian payment gateway official SDKs (ZarinPal, Zibal, IDPay, Vandar).
- Shipping (SnappCouriers, Tipax) and SMS (Melipa, Fanap) official integrations.
- ComfyUI / Three.js / AI media repos (referenced by OpenKatana, Comfy, Blender).
- ComfyUI license note: GPL-3.0 â†’ never deploy to commercial bundle.

## Next Steps

- Populate remaining repo rows with verified metadata.
- Record repository catalog in final deliverables.

