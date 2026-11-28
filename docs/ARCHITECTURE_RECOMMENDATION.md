# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\ARCHITECTURE_RECOMMENDATION.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Architecture Recommendation â€” Men's Fashion E-Commerce Platform

> Status: Part R â€” Architecture & Integration Evaluation
> Last updated: 2026-11-25
> Scope: Global Fashion Commerce engineering mission; isolated `fashion-commerce-lab` remains intact.

## Existing Part P Lab (Preserved)

`fashion-commerce-lab/` is an isolated Vite+React+TypeScript+Tailwind reference implementation implementing catalog, variant inventory, size selection, cart, checkout, mock payment adapter, order state machine, Persian RTL, SEO meta, analytics events, size recommendations, outfit suggestions, security utilities (rial/toman conversion, input validation, sanitization). TypeScript typecheck passes with 0 errors; Vite production build passes (236.54 kB JS gzip 73.34 kB). Lab is isolated â€” no live payment connectivity claimed.

## Recommended Production Architecture

| Layer | Selection | License | Rationale |
|-------|-----------|---------|-----------|
| Commerce engine | Medusa v2 | MIT | Native orders/products/variants/carts/checkout/payments; JS SDK; self-hostable |
| Storefront | Next.js + shadcn/ui + Radix UI + Tailwind | MIT | Server components, SSR/SSG, accessible primitives, responsive |
| State | Zustand (cart) | MIT | Lightweight client cart |
| Validation | Zod | MIT | Runtime schema validation |
| Search | Meilisearch | Apache 2.0 | Fast, self-hosted, good Persian support |
| Analytics | PostHog | MIT | Self-hosted, privacy-friendly |
| Customer support | Chatwoot | MIT | CRM/support inbox |
| AI assistant | Dify | MIT | RAG over catalog + orders |
| 3D visualization | Three.js + R3F + Drei | MIT | GLB models, PBR materials |
| Automation | Activepieces | MIT | Workflow automation (social, email, SMS) |
| Payments | Mock adapter (default) + provider-independent adapter | â€” | ZarinPal/Zibal/IDPay/Vandar via adapter, mock mode default |

## Payment Adapter Architecture

- `PaymentAdapter` interface: `requestPayment`, `verifyCallback`, `refund`
- Provider-independent: each gateway (ZarinPal, Zibal, IDPay, Vandar) implements the same interface
- Mock mode by default; no live payment connectivity claimed
- Idempotency key per payment request
- Server-side callback verification; never trust browser redirect
- Amount matching (order total == gateway amount)
- Duplicate callback handling (idempotent)
- Failure state transitions â†’ `payment_failed` â†’ `cancelled`/`refunded`
- Refund handling supported

## Order Lifecycle (State Machine)

cart â†’ checkout_started â†’ payment_pending â†’ payment_processing â†’ payment_succeeded â†’ order_created â†’ fulfilled â†’ shipped â†’ delivered â†’ completed

Terminal states: completed, cancelled, refunded
Failure branch at payment â†’ payment_failed â†’ order stays at checkout_started or cart

## RTL / Persian

- Persian RTL throughout (dir=rtl, lang=fa-IR, Vazirmatn font)
- Rial/Toman conversion: 1 Toman = 10 Rial; prices stored as integer Rial
- Persian digit normalization (Û°-Û¹ â†’ 0-9) for filtering
- Character normalization: Arabic ÛŒ/Ú© â†’ Persian ÛŒ/Ú©

## Security

- Server-side-only payment verification
- Idempotent callbacks
- Integer money values
- No fake payment success, stock, reviews, discounts
- No GPL/AGPL code in production bundle (ComfyUI GPL-3.0, Typesense GPL-3.0, Plausible AGPL, Matomo GPL avoided)
- Secrets never committed

## Integrations Safe to Test in Lab

- Mock payment adapter (no live calls)
- Cart calculations + inventory limits
- Order state machine transitions
- Size recommendation confidence
- Analytics event correctness
- RTL responsive behavior (desktop + mobile viewports)

## Not Implemented Yet

- Live Iranian payment gateway SDK integration (blocked pending sandbox credentials)
- Live search index (Meilisearch not self-hosted in lab)
- Live analytics ingestion
- Production deployment
- Official Enamad certification (requires regulatory application)

## Recommendation Summary

Adopt Medusa v2 (MIT) as commerce engine with Next.js storefront. Preserve Part P lab as the verified reference implementation. Implement integrations only where testable in isolation (mock adapter, cart, state machine, RTL, analytics). Do not claim live payment or regulatory certification.
