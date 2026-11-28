---
name: iranian-payment-gateway-engineering
description: Modular payment adapter interface for Iranian payment gateways — ZarinPal, Zibal, IDPay, Vandar, PayPing, NextPay, Behpardakht Mellat, Saman, Parsian, Sadad, Pasargad. Server-side integration only, mock adapters default.
---

# Iranian Payment Gateway Engineering

**Scope**: Modular, testable adapters for Iranian payment gateways. Zero client-side trust of payment success. All integration server-side.

## Activation Conditions
- Implementing a new gateway adapter
- Payment callback verification
- Transaction state management
- Idempotent callback handling
- Amount validation and currency conversion

## Expertise
Payment Systems Engineer, Senior Backend Engineer.

## Gateway Adapter Interface
```typescript
export interface PaymentAdapter {
  name: string;
  provider: string;
  // Configuration read from env vars only
  config: {
    merchantId: string;
    terminalId?: string;
    apiUrl: string;
    callbackUrl: string;
  };

  // Payment request (server-side)
  requestPayment({
    amountRial,        // integer, amount in Rial
    orderId,         // internal order reference
    callbackUrl,       // server callback endpoint
    metadata?: Record<string, unknown>;
  }): Promise<PaymentRequestResult>;

  // Callback verification (server)
  verifyCallback({ merchantRequestId, authority, status }): Promise<PaymentVerification>;

  // Refund processing
  refund({ transactionId, amountRial, reason }): Promise<RefundResult>;

  // Idempotency key generation
  generateIdempotencyKey(): string;
}
```

## Concrete Adapters (documented separately)

### ZarinPal
- Auth: merchant ID (from ZarinPal merchant panel)
- Payment request: amount, description, callback URL
- Authority: code returned → verify with ZarinPal API
- Refund: transaction ID + amount

### Zibal
- Similar pattern; server-only.

### IDPay
- Server-only.

### Vandar, PayPing, etc.
- Document each adapter; same interface contract.

## Mandatory Controls
- NEVER trust browser redirect for payment success.
- ALWAYS verify callback signature server-side.
- ALWAYS validate amount against DB order price.
- ALWAYS use idempotency keys.
- ALWAYS log transactions with full details.
- NEVER embed gateway credentials in frontend code.
- Currency: explicit Rial → Toman conversion at 10:1 display (per Iranian practice).

## Workflow
1. Cart → reserve inventory.
2. Checkout → create payment intent via adapter.requestPayment().
3. User redirected to gateway; user completes auth.
4. User redirected back to callback URL.
5. Adapter.verifyCallback() server-side.
6. If verified → consume reservation, create Order, return order confirmation.
7. If rejected → release inventory, show error, retry if appropriate.

## Testing
- Unit: adapter request/verify callbacks with mock data.
- Integration: end-to-end flow with sandbox/gateway test environment.
- Idempotency: same callback body twice → same result (no double order).
- Amount tampering: different amount from DB → reject.

## License & Security
- Verify each SDK license before integration (see License_Audit.md).
- No production payment calls without explicit authorization.
- All gateway keys/secrets in environment only.