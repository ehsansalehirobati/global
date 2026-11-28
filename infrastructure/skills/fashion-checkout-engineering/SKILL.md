---
name: fashion-checkout-engineering
description: High-conversion, fraud-resistant checkout engineering for men's fashion — guest/customer checkout, cart, coupon, shipping, payment state machine, order creation, confirmation, returns, refunds, idempotent financial operations.
---

# Fashion Checkout Engineering

**Scope**: Checkout flow end-to-end — cart → shipping → payment → order state → fulfillment, with mandatory fraud/correctness controls.

## Activation Conditions
- Checkout page implementation
- Payment provider integration
- Order state machine design
- Coupon/promo handling
- Refund/returns workflow

## Expertise
Payment Systems Engineer, Senior Full-Stack Engineer, Security Engineer.

## Order State Machine
```
CART → CHECKOUT_STARTED → PAYMENT_PENDING → PAYMENT_PROCESSING → PAYMENT_SUCCEEDED → PAYMENT_FAILED → ORDER_CREATED → FULFILLED → SHIPPED → DELIVERED → COMPLETED
                                                                                                          ↳ → RETURN_REQUESTED → RETURNED → REFUNDED / CANCELLED
```

## Mandatory Correctness Rules
1. Server-side price validation at checkout (never client).
2. Server-side stock reservation before payment.
3. Payment verification **server-side only** (never browser-redirect trust).
4. Idempotency on payment intent/callback (idempotency key = transaction ref).
5. Integer money (Rial) + explicit currency conversion.
6. Duplicate callback protection (check transaction ID dedupe).
7. Order confirmation only after server-verified success.
8. Failed payment → release reservation, retry logic.

## Fraud Controls
- Rate limiting, velocity checks, amount validation, duplicate detection.
- Fraud score; suspicious → manual review.
- Payment reconciliation.

## Conversion Requirements
- Guest checkout (email + password/OTP post-purchase).
- One-page or three-step; minimize friction.
- Cart persistence across devices (account or cookie).
- Coupon validation server-side (not client).
- Shipping estimation (carrier APIs).
- Payment options: gateway-specific adapters (ZarinPal, Zibal, IDPay, Vandar, ...).

## Testing
- Idempotency tests (duplicate callback).
- Payment fail path (release reservation).
- Stock oversell prevention.
- Fraud controls (rate limit, amount tampering).

## License & Security
- No client-trusted money. No secrets in client.

## Troubleshooting
- Payment gateway callback signature validation failure → re-verify.