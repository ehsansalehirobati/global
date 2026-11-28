---
name: ecommerce-testing
description: Testing strategy for fashion commerce — typecheck, lint, unit tests, integration tests, Playwright E2E, visual regression, payment state tests, idempotency, security scans, dependency scans, SEO checks, a11y checks, performance checks, build validation.
---

# E-Commerce Testing

**Scope**: Comprehensive testing for fashion commerce storefront and backend.

## Activation Conditions
- Before deploy to staging/production
- After checkout/payment changes
- New feature implementation
- Regression check

## Expertise
QA Engineer, Backend Engineer, Frontend Engineer.

## Test Pyramid
```
e2e (Playwright)           ← critical paths: cart→checkout→payment→order
integration                  ← API contracts, payment adapter, inventory
unit                         ← pure functions: price, size, variant, SKU
static                       ← tsc, lint, security scans
```

## Critical Test Suites
1. **typecheck** — `npx tsc --noEmit` (0 errors)
2. **lint** — code lint (0 errors)
3. **unit** — price calc, SKU uniqueness, variant inventory, size scoring
4. **integration** — payment adapter request/verify, Meilisearch sync, cart API
5. **Playwright E2E** — cart flow, checkout flow, payment success/fail, idempotency
6. **visual regression** — screenshots across 8 viewports (360–1920)
7. **payment state** — duplicate callback, amount tamper, fail path, reservation release
8. **security scans** — semgrep, gitleaks, trivy, npm audit
9. **dependency scan** — license check
10. **SEO checks** — schema validity, metadata, sitemap
11. **a11y checks** — axe-core/Lighthouse
12. **performance checks** — Lighthouse CI
13. **build validation** — `vite build` success

## Payment-Specific Tests
- Duplicate callback → idempotent (no double order).
- Amount tamper → rejected.
- Payment success → order created + reservation consumed.
- Payment fail → reservation released.
- Timeout → reservation released (TTL).

## Visual Regression
- 8 viewports: 360x800, 390x844, 430x932, 768x1024, 1024x768, 1280x720, 1440x900, 1920x1080.
- scrollWidth === clientWidth (no overflow).
- bodyOverflowX=visible.
- Screenshot baseline committed.

## Security Tests (mock environment ONLY)
- SQL injection → rejected
- XSS → escaped
- CSRF → rejected
- Amount tampering → rejected
- Duplicate payment callback → idempotent
- Unauth admin → 401
- Path traversal → blocked

## CI Gates
- All gates must pass before merge/deploy.
- Record results in VALIDATION_REPORT.md with timestamps.
- Mark VERIFIED only with evidence.

## License & Security
- Playwright: MIT.
- Semgrep: LGPL (CI).
- gitleaks: MIT.
- Trivy: Apache-2.0.
- Never run security/penetration tests against production without authorization.

## Troubleshooting
- Flaky e2e → add wait for network idle, retry logic.
- Layout shift → reserve image dimensions.