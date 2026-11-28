---
name: ecommerce-performance
description: Performance engineering for fashion storefronts — Core Web Vitals, image optimization, bundle discipline, lazy loading, font preload, CDN, rendering optimization, mobile performance.
---

# E-Commerce Performance

**Scope**: Performance targets and optimization for fashion e-commerce storefronts.

## Activation Conditions
- Storefront build / deploy
- Image performance tuning
- Bundle size analysis
- Font optimization
- Mobile performance review

## Expertise
Frontend Engineer, DevOps.

## Targets (Core Web Vitals)
- LCP < 2.5s (mobile)
- CLS < 0.1
- INP < 200ms
- TTFB < 600ms
- Search page load < 2s
- Product page load < 2.5s

## Optimization Techniques
- Images: WebP + AVIF, srcset, lazy loading, placeholder, optimize hero image (LCP).
- Fonts: preload Vazirmatn, font-display: swap.
- Bundle: code-split (React.lazy + Suspense), vendor chunk for Three.js, tree-shake unused.
- CSS: purge unused Tailwind.
- CDN: edge cache for static assets, long TTL.
- Rendering: requestIdleCallback for non-critical JS, avoid layout thrashing.
- Prefetch: hover preload for product links.

## Measurement
- Lighthouse CI (performance ≥ 90).
- Playwright (8 viewports, scrollWidth === clientWidth).
- Real User Monitoring (RUM) via PostHog/Sentry.
- Web Vitals in CI.

## Testing
- Build performance budget check.
- Lighthouse CI pass.
- Playwright overflow/regression (8 viewports).
- Mobile throttled network test.

## License & Security
- Lighthouse: Apache-2.0 (CI use).
- No license blockers.

## Troubleshooting
- LCP high → optimize hero image + font preload.
- CLS high → reserve space for images/ads.
- INP high → defer non-critical JS, use requestIdleCallback.