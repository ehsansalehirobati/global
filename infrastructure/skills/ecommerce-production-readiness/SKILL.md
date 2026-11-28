---
name: ecommerce-production-readiness
description: Deploy-readiness gates for fashion commerce — typecheck, lint, tests, Playwright QA, build validation, security scans, SEO audit, accessibility audit, performance budget, no secrets, incremental build, post-deploy smoke tests.
---

# E-Commerce Production Readiness

**Scope**: Pre-deploy and post-deploy validation for fashion e-commerce production releases.

## Activation Conditions
- Before any deploy to staging/production
- After critical changes (payment, checkout, security)
- Quarterly readiness review

## Expertise
DevOps Engineer, QA Engineer, Security Engineer.

## Pre-Deploy Gates
1. **typecheck** — `npx tsc --noEmit`: 0 errors
2. **lint** — 0 errors
3. **tests** — unit + integration pass
4. **Playwright QA** — cart→checkout→payment→order E2E pass
5. **Build** — `vite build` success, dist valid
6. **Security scans** — semgrep/gitleaks/trivy/npm audit clean
7. **Dependency audit** — `npm audit` no critical/high
8. **SEO audit** — schema valid, metadata present, sitemap generated
9. **Accessibility audit** — WCAG AA checks pass
10. **Performance audit** — Lighthouse CI ≥ thresholds
11. **No secrets** — grep confirms no keys/tokens in code
12. **No fake data** — no fabricated stock/reviews/discounts
13. **Payment sandbox verified** — adapters tested in sandbox

## Post-Deploy Smoke Tests
- Storefront loads (homepage, product page).
- Cart add works.
- Checkout loads.
- Payment sandbox callback verified.
- Admin login works (MFA enabled).
- Health endpoint returns 200.
- CDN assets reachable.
- Sitemap.xml accessible.
- Analytics events firing.

## Rollback Plan
- Feature flag on payment adapter (switch to mock).
- DB migration rollback script tested.
- Previous build tagged for instant rollback.
- Incident response contacts documented.

## Deployment Topology (recommended)
- Frontend: Vercel / Netlify / Docker on managed host.
- Backend: Docker containers, managed Postgres.
- Cache: Redis (sessions, reservations TTL).
- CDN: Cloudflare / Fastly (static assets, image proxy).
- Monitoring: Sentry + uptime + RUM.

## License & Security
- deploy-readiness skill: MIT-equivalent content.
- Deploy only with explicit authorization.
- Never deploy on Friday/holiday without rollback plan ready.

## Troubleshooting
- Build fails → revert to last known good tag.
- Payment adapter fails → feature flag → mock adapter.
- Health check fails → rollback + incident post-mortem.