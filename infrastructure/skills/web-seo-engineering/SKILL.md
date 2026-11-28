---
name: web-seo-engineering
description: Technical SEO engineering for web applications — semantic HTML, structured data (Schema.org), Core Web Vitals optimization, sitemaps, robots.txt, canonical URLs, meta tags, Open Graph, Twitter Cards, hreflang, crawl budget management, and search console integration.
---

# Web SEO Engineering

**Scope**: Universal — search optimization for any public-facing web application.

## Technical Foundation

### 1. Semantic HTML & Structure
- Single `<h1>` per page, hierarchical headings (h1→h2→h3)
- Landmarks: `<header>`, `<nav>`, `<main>`, `<aside>`, `<footer>`
- Article/schema-appropriate elements (`<article>`, `<section>`, `<figure>`)
- Descriptive `alt` text for all images (empty `alt=""` for decorative)
- Meaningful link text (no "click here")

### 2. Structured Data (Schema.org / JSON-LD)
```json
{
  "@context": "https://schema.org",
  "@type": "WebSite",
  "name": "Site Name",
  "url": "https://example.com",
  "potentialAction": {
    "@type": "SearchAction",
    "target": "https://example.com/search?q={search_term_string}",
    "query-input": "required name=search_term_string"
  }
}
```
- **Required types**: WebSite, Organization, WebPage, BreadcrumbList
- **Content types**: Article, Product, Event, FAQPage, HowTo, LocalBusiness
- **E-commerce**: Product, Offer, AggregateRating, Review, Brand
- **Validation**: Google Rich Results Test, Schema Markup Validator
- **Deployment**: Inline `<script type="application/ld+json">` in `<head>`

### 3. Meta Tags & Social
```html
<title>Page Title | Site Name</title>
<meta name="description" content="Unique, compelling, 150-160 chars">
<meta name="robots" content="index, follow">
<link rel="canonical" href="https://example.com/page">

<!-- Open Graph -->
<meta property="og:type" content="website">
<meta property="og:title" content="Page Title">
<meta property="og:description" content="Description">
<meta property="og:image" content="https://example.com/og-image.jpg">
<meta property="og:url" content="https://example.com/page">
<meta property="og:site_name" content="Site Name">
<meta property="og:locale" content="en_US">

<!-- Twitter Card -->
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="Page Title">
<meta name="twitter:description" content="Description">
<meta name="twitter:image" content="https://example.com/twitter-image.jpg">

<!-- hreflang (multi-language) -->
<link rel="alternate" hreflang="en" href="https://example.com/page">
<link rel="alternate" hreflang="fa" href="https://example.com/fa/page">
<link rel="alternate" hreflang="x-default" href="https://example.com/page">
```

## Core Web Vitals Optimization

### LCP (< 2.5s)
- Preload hero image: `<link rel="preload" as="image" href="/hero.webp">`
- Optimize hero: WebP/AVIF, correct dimensions, `fetchpriority="high"`
- Reduce TTFB: Edge caching, server-side rendering, optimized DB queries
- Eliminate render-blocking: Critical CSS inline, defer non-critical JS

### CLS (< 0.1)
- Reserve space for images/ads/iframes: `aspect-ratio` or explicit width/height
- Font loading: `font-display: swap` + preload critical fonts
- Avoid inserting content above existing (banners, cookie notices)

### INP (< 200ms)
- Code splitting: Route + component level
- Debounce/throttle event handlers
- Web Workers for heavy computation
- `isInputPending()` for yielding to main thread

## Crawling & Indexing

### Sitemaps
- `sitemap.xml` (auto-generated, < 50k URLs, < 50MB)
- Image sitemap for media-heavy sites
- Video sitemap for video content
- News sitemap for news publishers
- Lastmod accuracy (actual content change)

### Robots.txt
```
User-agent: *
Allow: /

Disallow: /admin/
Disallow: /api/
Disallow: /search?q=
Disallow: /*.pdf$

Sitemap: https://example.com/sitemap.xml
```

### Crawl Budget
- Noindex low-value pages (search results, filter combos, pagination beyond page 1)
- Consolidate duplicate content (canonical URLs)
- Fix soft 404s (pages returning 200 with "not found" content)
- XML sitemap ping on publish: `GET https://www.google.com/ping?sitemap=...`

## International SEO
- `hreflang` on every page (self-referencing + all alternates)
- `x-default` for language selector page
- Subdirectory structure: `/en/`, `/fa/`, `/ar/` (preferred over subdomains)
- Content translation (not auto-translate)
- Local keyword research per market

## JavaScript SEO
- Server-side rendering (Next.js, Astro, Nuxt) or dynamic rendering
- Ensure content in initial HTML (View Source test)
- Avoid `#` hash routing — use History API
- Prerender critical paths for crawlers

## Monitoring & Reporting
- **Google Search Console**: Coverage, performance, enhancements, manual actions
- **Bing Webmaster Tools**: Same + IndexNow API for instant indexing
- **Yandex.Webmaster** (for Russian market)
- **Rank tracking**: Target keywords, position changes
- **Technical audits**: Monthly (Screaming Frog, Sitebulb, Semrush)

## Deliverables
- `SEO_STRATEGY.md` — target keywords, content pillars, technical priorities
- `STRUCTURED_DATA_TEMPLATES/` — JSON-LD per page type
- `META_TAG_TEMPLATES/` — per route/page type
- `SITEMAP_GENERATOR` — automated, runs on deploy
- `SEO_AUDIT_REPORT.md` — monthly, with prioritized fixes

## When Invoked
Run during frontend implementation. Validates in CI (meta tags, structured data, sitemap).