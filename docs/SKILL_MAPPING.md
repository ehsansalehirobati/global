# Deduplicated Skill Mapping — E-Commerce Profile

**Profile**: `ecommerce`  
**Created**: 2026-11-25  
**Source**: Global skill inventory at `C:\Users\lenovop50\.config\kilo\skills\` (34 skills verified)  
**Referenced profile**: `project-profiles/ecommerce.profile.json`

## 1. Existing Global Skills (All 34 — Complete Inventory)

All 34 skills are present in the global skill directory; none are missing from the global environment.

| # | Skill | Domain | Presence |
|---|-------|--------|----------|
| 1 | `3d-fashion-product-visualization` | Fashion / Visualization | PRESENT |
| 2 | `ai-sales-assistant` | AI / Sales | PRESENT |
| 3 | `api-contract` | API / Contract | PRESENT |
| 4 | `deltadasht-design-system` | Design System / DeltaDasht | PRESENT |
| 5 | `deltadasht-rules` | Rules / DeltaDasht | PRESENT |
| 6 | `deploy-readiness` | Deployment | PRESENT |
| 7 | `ecommerce-accessibility` | Accessibility | PRESENT |
| 8 | `ecommerce-analytics` | Analytics | PRESENT |
| 9 | `ecommerce-conversion-optimization` | Conversion | PRESENT |
| 10 | `ecommerce-customer-support` | Support | PRESENT |
| 11 | `ecommerce-image-pipeline` | Images | PRESENT |
| 12 | `ecommerce-performance` | Performance | PRESENT |
| 13 | `ecommerce-production-readiness` | Production | PRESENT |
| 14 | `ecommerce-search-engineering` | Search | PRESENT |
| 15 | `ecommerce-security-engineering` | Security | PRESENT |
| 16 | `ecommerce-testing` | Testing | PRESENT |
| 17 | `fashion-checkout-engineering` | Fashion / Checkout | PRESENT |
| 18 | `fashion-content-generation` | Fashion / Content | PRESENT |
| 19 | `fashion-ecommerce-seo` | Fashion / SEO | PRESENT |
| 20 | `fashion-outfit-builder` | Fashion / Outfits | PRESENT |
| 21 | `fashion-product-catalog` | Fashion / Catalog | PRESENT |
| 22 | `fashion-product-page-design` | Fashion / Product Page | PRESENT |
| 23 | `fashion-size-recommendation` | Fashion / Sizing | PRESENT |
| 24 | `fashion-store-architecture` | Fashion / Architecture | PRESENT |
| 25 | `fashion-storefront-design` | Fashion / Storefront | PRESENT |
| 26 | `fashion-variant-inventory` | Fashion / Inventory | PRESENT |
| 27 | `iranian-ecommerce-compliance` | Compliance / Iranian | PRESENT |
| 28 | `iranian-payment-gateway-engineering` | Payments / Iranian | PRESENT |
| 29 | `mens-fashion-commerce-engineering` | Fashion / Umbrella | PRESENT |
| 30 | `persian-rtl` | RTL / Localization | PRESENT |
| 31 | `playwright-qa` | QA / Playwright | PRESENT |
| 32 | `product-photography-studio` | Photography | PRESENT |
| 33 | `social-commerce-automation` | Social / Automation | PRESENT |
| 34 | `threejs-cinematic` | 3D / Cinematic | PRESENT |

**Builtin skill**: `kilo-config` (Kilo configuration — builtin, not counted in the 34)

## 2. Fashion-Specific Skills (Deduplicated Set)

These are the fashion-commerce-specific skills drawn from the global inventory:

| Skill | Classification |
|-------|----------------|
| `mens-fashion-commerce-engineering` | Umbrella |
| `fashion-store-architecture` | Core |
| `fashion-product-catalog` | Core |
| `fashion-variant-inventory` | Core |
| `fashion-size-recommendation` | Core |
| `fashion-outfit-builder` | Core |
| `fashion-storefront-design` | Core |
| `fashion-product-page-design` | Core |
| `fashion-checkout-engineering` | Core |
| `fashion-ecommerce-seo` | Core |
| `fashion-content-generation` | Core |
| `fashion-storefront-design` | UI |
| `3d-fashion-product-visualization` | Visualization |
| `threejs-cinematic` | Visualization |
| `product-photography-studio` | Media |

**Total: 15 fashion-specific skills** (all referenced in `ecommerce.profile.json` `infra`)

## 3. Required Skills (E-Commerce Profile)

Required for a functioning fashion e-commerce bootstrap and validation:

| Skill | Reason | Profile Reference |
|-------|--------|-------------------|
| `mens-fashion-commerce-engineering` | Umbrella coverage for the fashion commerce ecosystem | `infra` |
| `fashion-store-architecture` | Headless commerce engine + data model selection | `infra` |
| `fashion-product-catalog` | Product data model (brand, category, variant, SKU) | `infra` |
| `fashion-variant-inventory` | Per-SKU stock, oversell prevention, reservations | `infra` |
| `fashion-size-recommendation` | Measurements-based sizing with uncertainty | `infra` |
| `fashion-outfit-builder` | Color/style compatibility matching | `infra` |
| `fashion-storefront-design` | Premium storefront layout + responsive nav | `infra` |
| `fashion-product-page-design` | Editorial product page layout + variant selectors | `infra` |
| `fashion-checkout-engineering` | Cart, coupon, shipping, payment state machine | `infra` |
| `fashion-ecommerce-seo` | Schema.org Product structured data + metadata | `infra` |
| `fashion-content-generation` | Product descriptions + campaign copy | `infra` |
| `iranian-payment-gateway-engineering` | Iranian gateway adapters (ZarinPal, Zibal, IDPay, etc.) | `infra` |
| `iranian-ecommerce-compliance` | Enamad, business identity, tax, data residency | `infra` |
| `ecommerce-security-engineering` | Auth, rate limiting, CSRF, XSS, fraud prevention | `infra` |
| `ecommerce-accessibility` | Semantic HTML, label bindings, WCAG AA | `infra` |
| `playwright-qa` | Multi-viewport QA, containment proof, DOM capture | `infra` |
| `api-contract` | DTO field names (otpCode), BIGINT money fields | `infra` |

**Total: 17 required skills** — all present in global inventory.

## 4. Optional Skills (E-Commerce Profile)

Enhancement skills; not required for core bootstrap:

| Skill | Reason | Profile Reference |
|-------|--------|-------------------|
| `ecommerce-analytics` | Revenue, conversion, AOV dashboards | `infra` |
| `ecommerce-conversion-optimization` | CRO, urgency/scarcity, upsell | `infra` |
| `ecommerce-customer-support` | Live chat, knowledge base, human handoff | `infra` |
| `ecommerce-image-pipeline` | Resizing, background removal, CDN | `infra` |
| `ecommerce-performance` | Core Web Vitals, lazy loading | `infra` |
| `ecommerce-production-readiness` | Production gates, smoke tests | `infra` |
| `ecommerce-search-engineering` | Catalog indexing, autocomplete, Meilisearch | `infra` |
| `ecommerce-testing` | Unit, integration, E2E, idempotency | `infra` |
| `ai-sales-assistant` | RAG product knowledge, size explanation | `infra` |
| `social-commerce-automation` | Campaign planning, publishing, follow-up | `infra` |
| `product-photography-studio` | White background + lifestyle product images | `infra` |
| `deploy-readiness` | Lint/typecheck/build/test/PQA gates | `infra` |

**Total: 12 optional skills** — all present in global inventory.

## 5. Conditional Skills (Market/Stack Dependent)

| Skill | Condition | Profile Reference |
|-------|-----------|-------------------|
| `persian-rtl` | Persian/Arabic text content | `infra` |
| `threejs-cinematic` | 3D / cinematic product exhibition | `infra` |
| `deltadasht-design-system` | DeltaDasht-based UI (not generic ecommerce) | Not in `infra` |
| `deltadasht-rules` | DeltaDasht-specific rules (not generic ecommerce) | Not in `infra` |

`deltadasht-design-system` and `deltadasht-rules` are DeltaDasht-specific, not part of the generic e-commerce profile; excluded from `infra` to keep the profile stack-agnostic.

## 6. Missing / Unavailable Skills

| Skill | Status | Notes |
|-------|--------|-------|
| None | — | All 34 global skills are present. `kilo-config` builtin available. |

**Finding**: Zero missing skills. The global skill inventory fully covers the e-commerce profile requirements.

## 7. Profile Reference Summary

The `ecommerce.profile.json` `infra` array references **29 skills** (17 required + 12 optional), all using the supported `skills/<name>` path format. Two skills (`deltadasht-design-system`, `deltadasht-rules`) are excluded as DeltaDasht-specific rather than generic e-commerce.

**Updated**: 2026-11-25T19:52:00Z