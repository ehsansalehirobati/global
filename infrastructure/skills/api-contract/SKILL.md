---
name: api-contract
description: NestJS/Prisma API contract discipline — DTO field names (otpCode), sandbox/demo OTP flow, BIGINT financial arithmetic, atomic document sequences.
---

# API Contract Discipline

**Scope**: `deltadashtnew/server/src`, `deltadashtnew/prisma`, `deltadashtnew/src/services/apiClient.ts`.

## Verify OTP contract (enforced correction)
- `POST /auth/verify-otp` body: `{ identifier, otpCode }`.
- Client `apiClient.verifyOtp` must send `otpCode` (not `code`). `code` → server `otpCode` undefined → `.trim()` throws.

## Sandbox / test mode OTP
- Server generates real 6-digit OTP, returned as `data.demoOtpCode`.
- `POST /auth/verify-otp` → `{ success: true, user }` (no `verified` field).
- Resend code source: nested `res.data.demoOtpCode` / `res.sandboxOtpCode`.

## Financial integrity
- `BIGINT` serialization for all Rial amounts; no float math for money.
- Atomic `DocumentSequence` for proforma/invoice numbering (concurrency-safe).

## Backend guardrails
- Do not alter auth guards, RBAC, Prisma schema, or financial pipelines without user request + matching test.
- Stack: NestJS 11, Prisma 6.19.3, MariaDB 11.4.13.

## When invoked
Before editing any API-calling or API-serving file, confirm DTO field names match exactly. After changes run `npm run lint` (`tsc --noEmit`) and `npm test`.
