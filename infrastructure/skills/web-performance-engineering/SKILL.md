---
name: web-performance-engineering
description: Web performance engineering — Core Web Vitals optimization, resource hints, critical rendering path, lazy loading, font loading, code splitting, bundle analysis, and runtime performance monitoring for any web application.
---

# Web Performance Engineering

**Scope**: Universal — measurable performance for any web project.

## Core Web Vitals Mastery

### Largest Contentful Paint (LCP)
**Target**: < 2.5s (75th percentile)
| Strategy | Implementation | Evidence |
|----------|---------------|----------|
| Optimize hero image/element | WebP/AVIF, correct dimensions, `fetchpriority="high"` | `lighthouse --output json` |
| Reduce server response time | Edge caching, CDN, TTFB < 80ms | `curl -w "%{time_total}" URL` |
| Eliminate render-blocking | Critical CSS inline (`<style>`), `defer`/`async` on scripts | `critical` npm package |
| Preconnect/dns-prefetch | `<link rel="preconnect">` + `<link rel="dns-prefetch">` for 3rd parties | `fetchpriority="high"` on hero |

### Cumulative Layout Shift (CLS)
**Target**: < 0.1 (75th percentile)
| Strategy | Implementation |
|----------|---------------|
| Reserve image dimensions | Explicit `width` + `height` or CSS `aspect-ratio` |
| Font loading | `font-display: swap`, preload critical fonts, avoid FOIT |
| Avoid content injection | Set `aria-hidden` + `opacity:0` before inject, then reveal |
| Ad/reserve slots | Placeholder with `ad-slot` dimensions, lazy load below-the-fold |

### Interaction Next Paint (INP)
**Target**: < 200ms (75th percentile)
| Strategy | Implementation |
|----------|---------------|
| Break up long tasks | `requestIdleCallback` for non-essential work, split main thread work |
| Debounce/throttle | `_.debounce` / `EventTarget.addEventListener(event, handler, { passive: true })` |
| Web Workers | Move heavy computation off main thread |
| reduce motion | Respect `prefers-reduced-motion: reduce` |

## Resource Optimization

### Image Pipeline
1. **Format selection**: WebP (92% Chrome coverage), AVIF (78% — fallback WebP)
2. **Resolution**: Serve exact display size + `srcset` for HiDPI
3. **Compression**: Lossless for graphics (PNG→WebP), lossy for photos (60-80 quality)
4. **Lazy loading**: `loading="lazy"` on `<img>`, IntersectionObserver for background images
5. **Blur placeholders**: Low-res SVG/WebP base64 preview (LQIP)

### Font Optimization
- **Subsetting**: Only load used glyphs via `font-feature-settings` or custom subsets
- **Display swap**: `font-display: swap` prevents FOFO/FOIT
- **Preload critical**: `<link rel="preload" as="font" href="...">` with `crossorigin`
- **Variable fonts**: Single file vs. multiple masters

### JavaScript Bundle
- **Code splitting**: Route-level + dynamic `import()` per component group
- **Tree-shaking**: `esbuild` / `vite` default, remove unused code
- **Minification**: `terser` (JS), `csso` / `cssnano` (CSS)
- **Source maps**: `hidden-source-map` in production, keep for Sentry

### Critical Path
1. HTML → CSSOM + DOM construction
2. Inline critical CSS (< 10KB) in `<head>`
3. Defer non-critical JS (`defer` attribute or `type="module"`)
4. Preload key resources (`<link rel="preload">`)
5. Lazy load below-the-fold

## Runtime Performance Monitoring

### Real User Monitoring (RUM)
- **Web Vitals JavaScript**: `navigator.sendBeacon('/web-vitals', ...)`
- **Metrics**: FID (now INP), FCP, TTI, KBIC, Resource Timing
- **Correlation**: User ID, page, viewport, browser, connection, navigation type

### Synthetic Monitoring
- **Lighthouse CI**: PR comments with scores, fail on regression
- **Playwright synthetic**: `await page.evaluate(() => new PerformanceObserver(...))`
- **Canary builds**: Different regions, connection speeds

### Metrics Dashboard (Grafana/Prometheus)
| Metric | Target | Alert |
|--------|--------|-------|
| LCP | < 2.5s | > 3.0s |
| CLS | < 0.1 | > 0.25 |
| INP | < 200ms | > 500ms |
| FID (legacy) | < 100ms | > 300ms |
| TTI | < 3.0s | > 5.0s |
| TBT | < 200ms | > 500ms |

## Performance Budget Table
| Category | Budget | Rationale |
|----------|--------|-----------|
| Total page weight | < 500KB gzipped | Mobile 3G, data caps |
| JS execution | < 50ms main-thread time | Interaction latency |
| Image weight | < 300KB total | LCP contributor |
| Font weight | < 100KB total | Render-blocking |
| Third-party scripts | < 50KB | Privacy, load time |

## Testing Tools
| Tool | Purpose | Integration |
|------|---------|------------|
| Lighthouse | Audits, CI fail, budgets | `lighthouse-ci` |
| Playwright | Synthetic, real browser | CI/CD step |
| WebPageTest | Waterfall, 3G/4G sim | Manual/QA |
| CrUX | Real-user, Google Search Console | Public |
| Lighthouse CI | Regression, PR comments | GitHub Actions |

## Deliverables
- `PERFORMANCE_BUDGET.md` — budgets + measurement targets
- `RESOURCE_HINTS.md` — preconnect, dns-prefetch, preload config
- `CODE_SPLITTING_MAP.md` — route → bundle mapping
- `FONTS_SUMMARY.md` — subsetting, preload strategy
- `RUM_ENDPOINT.md` — ingestion, correlation, dashboard config

## When Invoked
Run after frontend design tokens. Metrics feed CI/CD and performance budgets.