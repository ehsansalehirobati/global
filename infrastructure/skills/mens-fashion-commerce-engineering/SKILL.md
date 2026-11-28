---
name: mens-fashion-commerce-engineering
description: Master umbrella skill for the entire men's fashion e-commerce ecosystem — architecture, domain models, storefront design, payments, security, SEO, analytics, AI, 3D, Persian RTL. Load for any task touching fashion commerce.
---

# Men's Fashion Commerce Engineering

**Scope**: Any task involving a men's fashion e-commerce store — catalog, variants, cart, checkout, payments, storefront, 3D product visualization, AI assistant, Iranian compliance, SEO, analytics.

## Activation Conditions
- Building or modifying a fashion storefront
- Product catalog / variant / SKU work
- Size/color selection, outfit builder
- Checkout, payment, order state machine
- Iranian payment gateway integration (ZarinPal, Zibal, IDPay, Vandar, etc.)
- Persian/RTL fashion UI
- 3D product visualization
- AI image/video/product photography pipeline
- SEO for fashion product pages
- Analytics event schema for commerce
- Customer support / AI sales assistant
- Social automation for fashion marketing

## Expertise
Principal E-commerce Architect, Senior Full-Stack Engineer, UI/UX Creative Director, Payment Systems Engineer, SEO Specialist, Cybersecurity Engineer, DevOps Engineer, Autonomous QA.

## Mandatory Rules (inherited from global AGENTS.md)
- NEVER commit secrets/keys/tokens.
- NEVER modify deltadashtnew/MiniRoyal.
- NEVER use overflow-x: hidden/clip on body/html.
- NEVER load unrelated sample 3D models (Duck.glb etc.) as products.
- ALWAYS bind `<label htmlFor>` to `<input id>`.
- ALWAYS prove scrollWidth <= clientWidth.
- ALWAYS use `otpCode` for verify-otp.
- ALWAYS use `npm install --legacy-peer-deps`.
- NEVER fake payment success; NEVER fabricate stock/reviews/discounts.

## Architecture
Primary commerce: **Medusa v2** (MIT). Storefront: **Next.js + shadcn/ui + Radix + Tailwind**. Search: **Meilisearch** (MIT). Analytics: **PostHog** (MIT). AI support: **Chatwoot + Dify** (MIT). 3D: **Three.js + R3F + Drei**. Automation: **Activepieces** (MIT).

## Workflow
1. Load the specific sub-skill for the task (see Related Skills).
2. Follow the sub-skill's workflow and gates.
3. Validate with tests (typecheck, lint, Playwright, build).
4. Record evidence in VALIDATION_REPORT.md.

## Best Practices
- Server-side validation for all money/stock operations.
- Idempotent payment callbacks; never trust browser redirect.
- Integer money values (Rial/Toman) with explicit currency units.
- Responsive by default (8 viewports tested).
- Accessible (semantic HTML, lang, contrast).
- SEO complete (schema.org Product, metadata, sitemap).

## Anti-Patterns
- Client-side payment confirmation.
- Hardcoded credentials.
- Fabricated stock/reviews/discounts.
- Multiple competing commerce backends.
- GPL/AGPL code in production bundle.

## Related Skills
- fashion-store-architecture, fashion-product-catalog, fashion-variant-inventory
- fashion-size-recommendation, fashion-outfit-builder
- fashion-storefront-design, fashion-product-page-design
- fashion-checkout-engineering, iranian-payment-gateway-engineering
- iranian-ecommerce-compliance, ecommerce-security-engineering
- fashion-ecommerce-seo, ecommerce-analytics
- ai-sales-assistant, social-commerce-automation
- product-photography-studio, ecommerce-image-pipeline
- 3d-fashion-product-visualization, ecommerce-search-engineering

## License & Security Warnings
- ComfyUI is GPL-3.0 — never deploy.
- Typesense/Plausible/Matomo are copyleft — use Meilisearch/PostHog instead.
- Verify all Iranian payment SDK licenses before use.
- No production payment calls without explicit authorization.