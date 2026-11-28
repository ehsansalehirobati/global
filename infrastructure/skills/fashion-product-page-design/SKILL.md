---
name: fashion-product-page-design
description: High-conversion men's fashion product page design — editorial layout, hierarchy, imagery, storytelling, variant/size selectors, price, rating, reviews, add-to-cart, wishlist, SKU display, 3D/gallery, SEO meta.
---

# Fashion Product Page Design

**Scope**: Building high-conversion product pages for men's fashion — layout, hierarchy, content, interactions, SEO, analytics.

## Activation Conditions
- Building product detail page
- Editorial product layout
- Pricing/discounts display
- Reviews/RATINGS display
- Add-to-cart flow
- Product SEO (schema.org)

## Expertise
UI/UX Creative Director, Copywriter (product), SEO Specialist, Conversion Optimizer.

## Product Page Architecture
```
/product/:slug
├── Hero: 3D/Gallery image + name + price + CTA
├── Product info: name, rating, reviews count, price, compareAt, discount, SKU, stock badge
├── Media: gallery (3-5 images, model, details, size chart), 3D option
├── Variants: size (swatches) + color (swatches), both required
├── Add to cart: qty selector (sizing-aware), add
├── Buy now: add + go to checkout
├── Outfit: complete the look
├── Shipping: delivery estimates, international
├── Returns: policy, timelines
├── Reviews: list, write, helpful, verified
├── SEO: JSON-LD Product, metadata, canonical, OG, breadcrumbs, alt text
└── Analytics: product_view, variant_selection, add_to_cart
```

## Conversion Elements
- Clear price hierarchy (price, compare-at, discount %)
- Stock status (in stock / low / out)
- SKU display
- Size chart link (on hover / drawer)
- Fit explanation (loose/regular/tight)
- Delivery estimate
- Return policy
- Reviews with verified purchase only
- No fabricated reviews/stock/discounts

## Mandatory
- Product JSON-LD with variants, price, availability, brand, SKU, GTIN (if available).
- Alt text descriptive + non-spammy (no keyword stuffing).
- Persian content support (RTL, Vazirmatn, dir=rtl, lang=fa-IR).
- Numeric/model codes dir="ltr".
- Human-written copy preferred; AI draft subject to review.

## Testing
- E2E: product view → select variant → add to cart → checkout.
- SEO: schema validation, metadata.
- Accessibility: labels, swatches aria-pressed.

## License & Security
- No fabrication. No client-trusted price/stock.

## Troubleshooting
- Discrepancy between cart product and page product → SKU-based consistency.

## License & Security
- No license issue. Security: server-validates stock/price.