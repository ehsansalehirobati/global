---
name: deltadasht-rules
description: Engineering rules & contract discipline for DeltaDasht — API DTO field names, no overflow masking, label bindings, BIGINT financial arithmetic, OTP verify field contract.
---

# DeltaDasht Engineering Rules

**Scope**: All backend/frontend changes touching `deltadashtnew/server`, `deltadashtnew/src`, `deltadashtnew/prisma`.

## API contract discipline (authoritative)
- `POST /auth/verify-otp` request body: `{ identifier, otpCode }`. `apiClient.verifyOtp` **must** send `otpCode` (not `code`) to match `VerifyOtpDto`. Sending `code` leaves server-side `otpCode` undefined and `.trim()` throws `Cannot read properties of undefined`.
- In test/sandbox mode the server generates a real 6-digit OTP returned as `data.demoOtpCode`; POST `/auth/verify-otp` responds with `{ success: true, user }` (no `verified` field).
- OTP resend code comes from nested `res.data.demoOtpCode` / `res.sandboxOtpCode`.

## DOM & layout rules
- Never `overflow-x: hidden` on `<body>`; never `overflow-x: clip` on `html`/`body`. Prove `scrollWidth === clientWidth` across all viewports.
- No unrelated sample 3D models as products.
- Explicit `htmlFor`/`id` binding on every form label + input/select/textarea.
- Visible `:focus-visible` outlines.

## Financial integrity
- `BIGINT` monetary serialization for all Rial amounts; no float math for money.
- Atomic document sequences (`DocumentSequence`) for proforma/invoice numbering; concurrency-safe.

## Backend rules
- Do not alter authentication guards, RBAC, Prisma schema, or financial calculation pipelines without explicit user request and a corresponding test.
- NestJS 11 + Prisma 6.19.3 + MariaDB 11.4.13.

## When invoked
Before editing any API-calling or API-serving file, confirm the DTO field names match exactly (`otpCode`, not `code`). Before any layout change, confirm no `overflow-x` masking and all labels are bound. Run `npm run lint` (`tsc --noEmit`) after changes.
