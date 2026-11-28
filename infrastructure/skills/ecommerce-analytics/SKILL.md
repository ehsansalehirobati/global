---
name: ecommerce-analytics
description: Privacy-conscious analytics for fashion commerce — event schema, dashboards (revenue, conversion, AOV, abandonment, product performance, returns, retention, traffic), AI business analyst.
---

# E-Commerce Analytics

**Scope**: Defining, instrumenting, and reporting analytics events for fashion commerce with privacy-conscious practices.

## Activation Conditions
- Adding analytics to product/category pages
- Cart/checkout funnel instrumentation
- Dashboard/report implementation
- Privacy compliance (consent, minimal PII)

## Expertise
Data Engineer, Analyst.

## Event Schema (commerce)
| Event | Trigger | Key Properties |
|---|---|---|
| product_view | Product page load | productId, sku, brand, priceRial, category |
| category_view | Category page | categoryId, filters, page |
| search | Search submission | query, resultsCount, filters |
| filter_applied | Filter toggle | filterName, value |
| variant_select | Variant pick | variantId, sizeId, colorId |
| size_select | Size pick | sizeId |
| add_to_cart | Add to cart | productId, variantId, qty, priceRial |
| remove_from_cart | Remove from cart | productId, variantId |
| checkout_start | Checkout start | orderId, cartValueRial |
| payment_success | Payment verified | orderId, amountRial, gateway |
| payment_failure | Payment rejected | orderId, amountRial, reason |
| order_complete | Order confirmed | orderId, amountRial, items[] |
| coupon_used | Coupon applied | couponCode, discountRial |
| wishlist_add | Wishlist add | productId |
| wishlist_remove | Wishlist remove | productId |
| support_interaction | Chat/ticket | type, channel |
| zero_results_search | Search empty | query |

## Privacy Rules
- NO sensitive PII (ID, exact address, health) in analytics events.
- Order ID (not customer ID) for transaction events.
- Consent banner before analytics cookies.
- Respect DNT / opt-out.
- Data retention limits (e.g., 90 days).

## Dashboards
- Revenue (daily/weekly/monthly)
- Conversion rate (sessions → orders)
- Average order value (AOV)
- Cart abandonment rate
- Product performance (views, adds, orders, revenue)
- Variant performance (size/color popularity)
- Inventory turnover
- Return rate
- Customer retention
- Traffic sources
- Campaign performance

## Tools
- PostHog (MIT) — primary recommendation
- Umami (MIT) — self-hosted alternative
- Plausible (AGPL-3.0 — avoid for commercial SaaS)
- Matomo (GPL-3.0 — avoid for commercial SaaS)

## Testing
- Event schema validation (all required fields present).
- Funnel consistency (add_to_cart → checkout_start → order_complete counts).
- No sensitive data in events (grep review).
- Privacy compliance (consent gate).

## License & Security
- PostHog/Umami: MIT.
- No sensitive PII stored.

## Troubleshooting
- Events missing → check consent banner gating.
- Funnel drop-off high → investigate UX (checkout friction).