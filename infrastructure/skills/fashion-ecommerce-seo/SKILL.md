---
name: fashion-ecommerce-seo
description: Technical SEO for men's fashion e-commerce — schema.org Product structured data, variants, price/availability/brand/SKU/GTIN, images, breadcrumbs, canonical URLs, metadata, sitemap, robots, Open Graph, search-friendly filters, duplicate prevention, Persian content, alt text.
---

# Fashion E-Commerce SEO

**Scope**: Applying mandatory SEO to every fashion product and category page.

## Activation Conditions
- Product page SEO implementation
- Category page SEO implementation
- Sitemap / robots generation
- Structured data validation
- Canonical / metadata setup
- Open Graph tags

## Mandatory Product SEO
- [ ] Product JSON-LD schema.org
- [ ] Variants in schema (offers, price, availability)
- [ ] Price + currency (Rial/Toman)
- [ ] Availability (inStock/outOfStock)
- [ ] Brand
- [ ] SKU
- [ ] GTIN (if available)
- [ ] Product images + alt text
- [ ] Breadcrumbs (JSON-LD + visible)
- [ ] Canonical URL
- [ ] Metadata (title, description)
- [ ] Sitemap inclusion
- [ ] Robots.txt compliance
- [ ] Open Graph (og:type, og:title, og:description, og:image)
- [ ] Twitter Card tags
- [ ] Search-friendly filter URLs
- [ ] Duplicate page prevention (canonical, noindex on filters)
- [ ] Persian content support (dir=rtl, lang=fa-IR, Vazirmatn)
- [ ] Descriptive alt text (no keyword stuffing)

## Schema Example
```json
{
  "@type": "Product",
  "name": "...",
  "image": [...],
  "description": "...",
  "brand": { "@type": "Brand", "name": "..." },
  "sku": "...",
  "mpn": "...",
  "gtin": "...",
  "offers": {
    "@type": "AggregateOffer",
    "priceCurrency": "IRR",
    "lowPrice": "...",
    "highPrice": "...",
    "offerCount": N,
    "availability": "InStock"
  },
  "aggregateRating": {...},
  "review": [...]
}
```

## Best Practices
- Human-written product descriptions (AI draft + human review).
- No fabricated reviews, ratings, stock, discounts, specs.
- Responsive images (srcset, WebP).
- Lazy loading below fold.
- Clean URL slugs (Persian transliteration + English).
- Meta title under 60 chars, description under 160 chars.

## Testing
- Schema validation (Google Rich Results Test / validator.schema.org).
- Lighthouse SEO audit.
- Sitemap.xml validity (submit to Search Console).
- Canonical consistency.
- Persian text rendering + RTL.

## License & Security
- schema.org = open vocabulary (no license).
- No license blockers.

## Troubleshooting
- Rich results not showing → check schema validity + page indexability.