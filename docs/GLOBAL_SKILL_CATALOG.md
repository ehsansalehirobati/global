# Global Skill Catalog

**Status**: OPERATIONALLY VERIFIED
**Source**: `%USERPROFILE%\.config\kilo\skills\` — 66 skills (66 directories with SKILL.md, 4 additional files)
**Catalog date**: 2026-11-26

## Skill Inventory by Domain

### Fashion Commerce Engineering (Umbrella) — 33 skills
| Skill | Path | Description |
|-------|------|-------------|
| mens-fashion-commerce-engineering | `skills/mens-fashion-commerce-engineering/` | Master umbrella for men's fashion e-commerce ecosystem |
| fashion-store-architecture | `skills/fashion-store-architecture/` | Headless commerce engine, data model, services, deployment topology |
| fashion-product-catalog | `skills/fashion-product-catalog/` | Product data model: brand, collection, category, variant, SKU, size, color, material |
| fashion-variant-inventory | `skills/fashion-variant-inventory/` | Multi-variant inventory: per-SKU stock, reservations, oversell prevention |
| fashion-size-recommendation | `skills/fashion-size-recommendation/` | Measurements-based suggestions with uncertainty |
| fashion-outfit-builder | `skills/fashion-outfit-builder/` | Matching products by color, style, season, inventory, price |
| fashion-storefront-design | `skills/fashion-storefront-design/` | Editorial layouts, product pages, responsive nav, cart drawer |
| fashion-product-page-design | `skills/fashion-product-page-design/` | High-conversion men's fashion product page design |
| fashion-checkout-engineering | `skills/fashion-checkout-engineering/` | Guest/customer checkout, cart, coupon, shipping, payment state machine |
| iranian-payment-gateway-engineering | `skills/iranian-payment-gateway-engineering/` | Modular payment adapter: ZarinPal, Zibal, IDPay, Vandar, PayPing, NextPay, etc. |
| iranian-ecommerce-compliance | `skills/iranian-ecommerce-compliance/` | Business identity, Enamad, tax, data residency, payment gateway requirements |
| ecommerce-security-engineering | `skills/ecommerce-security-engineering/` | Auth, authz, rate limit, input validation, CSRF, XSS, SQLi, fraud, audit logging |
| fashion-ecommerce-seo | `skills/fashion-ecommerce-seo/` | schema.org Product, variants, Persian content, alt text |
| ecommerce-analytics | `skills/ecommerce-analytics/` | Privacy-conscious analytics: revenue, conversion, AOV, abandonment |
| ai-sales-assistant | `skills/ai-sales-assistant/` | RAG product knowledge, size explanation, outfit matching, real inventory |
| ecommerce-customer-support | `skills/ecommerce-customer-support/` | Live chat, human dashboard, knowledge base, RAG, conversation history |
| social-commerce-automation | `skills/social-commerce-automation/` | New product publication, caption/hashtag, scheduling, follow-up |
| product-photography-studio | `skills/product-photography-studio/` | AI product photography pipeline |
| ecommerce-image-pipeline | `skills/ecommerce-image-pipeline/` | Resizing, background removal, upscaling, compression, CDN, WebP |
| 3d-fashion-product-visualization | `skills/3d-fashion-product-visualization/` | GLB/GLTF loading, rotation, zoom, lighting, material, camera presets |
| ecommerce-search-engineering | `skills/ecommerce-search-engineering/` | Catalog indexing, Persian indexing, autocomplete, filters, Meilisearch |
| ecommerce-performance | `skills/ecommerce-performance/` | Core Web Vitals, image optimization, bundle discipline, lazy loading |
| ecommerce-accessibility | `skills/ecommerce-accessibility/` | Semantic HTML, label bindings, contrast, reduced motion, Persian RTL |
| ecommerce-testing | `skills/ecommerce-testing/` | Typecheck, lint, unit, integration, Playwright E2E, visual regression |
| ecommerce-production-readiness | `skills/ecommerce-production-readiness/` | Deploy-readiness gates, security scans, SEO audit, a11y audit |
| ecommerce-conversion-optimization | `skills/ecommerce-conversion-optimization/` | Product page layout, cart abandonment, social proof, A/B testing |
| fashion-content-generation | `skills/fashion-content-generation/` | Product descriptions, campaign pages, social captions, editorial |
| deltadasht-design-system | `skills/deltadasht-design-system/` | Production design constitution: tokens, Persian typography, spatial 3D, motion |
| deltadasht-rules | `skills/deltadasht-rules/` | Engineering rules & contract discipline: API DTO, overflow, label binding, BIGINT, OTP |
| persian-rtl | `skills/persian-rtl/` | Persian/Arabic RTL typography: Vazirmatn stack, line-height, letter-spacing, dir="ltr" on codes |
| threejs-cinematic | `skills/threejs-cinematic/` | Three.js cinematic & scroll-film: studio IBL, motion damping, HUD docking |
| deploy-readiness | `skills/deploy-readiness/` | Production readiness gates: lint/typecheck, build, tests, Playwright QA, bundle |
| playwright-qa | `skills/playwright-qa/` | Visual QA loop: multi-viewport screenshots, contact-*.png baseline, scrollWidth check |
| api-contract | `skills/api-contract/` | NestJS/Prisma API contract: DTO field names, sandbox OTP, BIGINT, atomic sequences |

### Universal Web Engineering (New Ecosystem) — 33 skills
| Skill | Path | Description |
|-------|------|-------------|
| admin-panel-engineering | `skills/admin-panel-engineering/` | Complete custom admin panel: RBAC dashboards, CRUD, data tables, forms, audit logs |
| api-integration-engineering | `skills/api-integration-engineering/` | External API integration: contract-first, retry/timeout, webhook, rate limit, OAuth2 |
| authentication-authorization | `skills/authentication-authorization/` | Complete auth/authorization: identity providers, OAuth2/OIDC, JWT/session, RBAC/ABAC, MFA |
| backend-engineering | `skills/backend-engineering/` | Secure backend: API design, input validation, error handling, rate limiting, caching, jobs |
| database-design | `skills/database-design/` | Database design: modeling, migrations, indexing, query optimization, replication, backup |
| web-seo-engineering | `skills/web-seo-engineering/` | Technical SEO: schema.org, Core Web Vitals, sitemaps, robots, canonical, meta, OG, hreflang |
| web-performance-engineering | `skills/web-performance-engineering/` | Performance: CWV, resource hints, critical path, lazy loading, font preload, CDN, bundle |
| web-accessibility-engineering | `skills/web-accessibility-engineering/` | WCAG 2.1/2.2 AA/AAA: semantic HTML, ARIA, keyboard, focus, contrast, reduced motion, screen reader |
| web-automated-testing | `skills/web-automated-testing/` | Complete testing: unit, integration, E2E, visual regression, test data, CI/CD, flaky mitigation |
| web-production-build | `skills/web-production-build/` | Production build: tsc, bundling, code splitting, minification, asset optimization, source maps |
| shared-hosting-deployment | `skills/shared-hosting-deployment/` | cPanel/Plesk/FTP/SFTP/Node.js Passenger deploy: .htaccess/web.config, DB import, SSL, DNS |
| website-monitoring-backup-recovery | `skills/website-monitoring-backup-recovery/` | Uptime monitoring, synthetic transactions, error tracking, DB backup PITR, off-site, restore |
| web-requirements-research | `skills/web-requirements-research/` | Requirements research: stakeholder interviews, feature discovery, constraints, ADRs |
| web-architecture-selection | `skills/web-architecture-selection/` | Stack selection: frontend, backend, DB, hosting, CI/CD, trade-off analysis |
| github-repository-integration | `skills/github-repository-integration/` | Repo validation: quality scoring, license, maintenance, deps, safe integration |
| frontend-design-engineering | `skills/frontend-design-engineering/` | Frontend design system: responsive, tokens, components, RTL/LTR, accessibility, performance |
| universal-website-engineering | `skills/universal-website-engineering/` | Master umbrella for reusable Universal Web Engineering Ecosystem |
| shared-hosting-architecture | `skills/shared-hosting-architecture/` | Shared hosting architecture: capability matrix, architecture fallback, VPS/Node path |
| laravel-production-engineering | `skills/laravel-production-engineering/` | Laravel production: composer prod deps, build outside prod, public root isolation, migrations |
| filament-custom-admin | `skills/filament-custom-admin/` | Custom Filament admin: login, RBAC, dashboard, CRUD, RTL, custom design |
| livewire-engineering | `skills/livewire-engineering/` | Livewire for shared hosting: reactive PHP UI, no Node/Redis required |
| custom-admin-panel-engineering | `skills/custom-admin-panel-engineering/` | Custom admin panel methodology: custom UI on reusable foundations |
| website-design-intelligence | `skills/website-design-intelligence/` | Premium website design: tokens, layout, typography, color, imagery, animation, RTL, a11y |
| visual-page-builder-engineering | `skills/visual-page-builder-engineering/` | Page builder evaluation: embeddability, JSON model, custom components, security, RTL |
| cpanel-deployment-engineering | `skills/cpanel-deployment-engineering/` | cPanel deploy: Git Version Control, UAPI, .cpanel.yml, document root, PHP config, rollback |
| directadmin-deployment-engineering | `skills/directadmin-deployment-engineering/` | DirectAdmin deploy: file manager/SFTP, API, .htaccess, document root, cron, PHP selector |
| github-actions-deployment | `skills/github-actions-deployment/` | GitHub Actions CI/CD: build, test, artifact, staging, production gate, secrets, health check |
| ftp-ftps-sftp-deployment | `skills/ftp-ftps-sftp-deployment/` | FTP/FTPS/SFTP deploy: encrypted transfer, exclusions, secret protection, dry-run, rollback |
| hosting-capability-detection | `skills/hosting-capability-detection/` | Host capability probe: PHP/Node/DB/Redis/Docker/SSH/cron/limits, architecture selection |
| deployment-rollback-and-recovery | `skills/deployment-rollback-and-recovery/` | Deploy rollback: artifact/DB/file rollback, traffic switch, health verification, runbook |
| php-security-engineering | `skills/php-security-engineering/` | PHP security: input validation, output encoding, SQLi/XSS/CSRF, upload security, OWASP |
| web-security-auditing | `skills/web-security-auditing/` | Security audit: headers, CORS, auth, secrets, deps, rate limit, files, audit logs |
| custom-authentication-and-rbac | `skills/custom-authentication-and-rbac/` | Custom auth/RBAC: login/MFA/passwordless, sessions/JWT, roles/permissions, policies, lockout |
| hosting-integration-engineering | `skills/hosting-integration-engineering/` | Web server integration: Apache/Nginx/Passenger/LiteSpeed, headers, TLS, cron, health |
| persian-rtl-web-engineering | `skills/persian-rtl-web-engineering/` | Persian RTL web: Vazirmatn, line-height, Persian digits, bidi-safe, content generation |
| ultra-engineering | `skills/ultra-engineering/` | ULTRA Intelligence & Engineering Protocol: task classification, evidence-based research, root-cause, tool verification, critical self-review, honest status reporting |
| production-readiness-audit | `skills/production-readiness-audit/` | Production readiness: typecheck, lint, tests, build, security, a11y, perf, deploy, monitoring |

## Loading Rules (Global AGENTS.md)

- **Always** load `deltadasht-design-system` for any DeltaDasht UI work
- **Always** load `deltadasht-rules` for any DeltaDasht API/layout change
- **Always** load `persian-rtl` for any Persian/Arabic text
- **Always** load `threejs-cinematic` for Three.js or scroll-film components
- **Always** load `playwright-qa` for visual QA
- **Always** load `api-contract` for NestJS/Prisma API changes
- **Always** load `deploy-readiness` before declaring production readiness
- **Always** load `mens-fashion-commerce-engineering` for ANY task in the menswear e-commerce ecosystem
- **Always** load `universal-website-engineering` for ANY task in the universal web engineering ecosystem
- **Always** load `shared-hosting-architecture` for shared hosting projects
- **Always** load `shared-hosting-deployment` for shared hosting deployment
- **Always** load `production-readiness-audit` before declaring production readiness
- **Always** load `ultra-engineering` for Complex/Critical tasks or `/ultra` invocation; concise rules in AGENTS.md apply always-on

## Skill Source-of-Truth Locations

1. Primary: `%USERPROFILE%\.config\kilo\skills\` — global Kilo skills
2. Mirror: `C:\Users\lenovop50\Documents\GitHub\global\infrastructure\skills\` — management workspace copy
3. Knowledge library: `%USERPROFILE%\KiloResources\FashionCommerce\` — research docs feeding skills
4. Machine-readable catalog: `C:\Users\lenovop50\Documents\GitHub\global\infrastructure\catalogs\skills.json`

## Maintenance

- New skills added to global config must be cataloged here and in `skills.json`.
- Skill version changes reflected in `CHANGELOG.md` (AutonomousMission).
- Cross-project validation verifies skill discoverability and load success.