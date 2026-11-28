# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\Reports\PAYMENT_GATEWAY_MATRIX.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Iranian Payment Gateway Matrix

**Project**: Kilo Fashion Commerce Lab (menswear e-commerce reference)
**Currency**: Rial (1 Toman = 10 Rial) â€” integer amounts only, no decimals
**Rule**: All payment verification server-side only; callbacks idempotent via idempotency keys

---

## Gateway Options

| Gateway | License | Status | Sandbox | Production Readiness | Notes |
|---------|---------|--------|---------|---------------------|-------|
| ZarinPal | Proprietary | Not integrated | Available (merchant sandbox account) | Requires merchant ID + API key | Most common Iranian PG; verify callbacks server-side |
| ParsPal | Proprietary | Not integrated | Available (test merchant) | Requires merchant credentials | Alternative Iranian PG |
| Pay.ir | Proprietary | Not integrated | Available (test mode) | Requires merchant account | Lightweight API |
| IDPay | Proprietary | Not integrated | Available (sandbox) | Requires merchant account | Growing PG option |
| Mock Adapter (internal) | MIT | INTEGRATED (default) | Always-on | Not for production | Used in reference implementation |

---

## Mock Adapter Contract (`src/lib/payment.ts`)

```
requestPayment({ orderId, amountRial, callbackUrl, idempotencyKey }) -> { success, transactionId, error }
verifyCallback({ status, authority }) -> { success }
refund(txnId, amountRial) -> { success }
```

- `amountRial` validated as positive integer (Rial, not Toman).
- `generateIdempotencyKey()` produces unique keys per request.
- `verifyCallback` returns `success: true` for `{ status: "ok" }`, `false` otherwise.

---

## Integration Rules

1. **Server-side verification only** â€” never trust frontend payment results.
2. **Idempotent callbacks** â€” store `idempotencyKey`; reject duplicate processing.
3. **Integer Rial** â€” validate with `validateAmountRial()`; convert Tomanâ†’Rial via `tomanToRial()`.
4. **No secrets in client** â€” merchant API keys live on server only.
5. **Mock default** â€” real gateway requires sandbox credentials from provider.

