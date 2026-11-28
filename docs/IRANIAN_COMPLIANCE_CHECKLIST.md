# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\Reports\IRANIAN_COMPLIANCE_CHECKLIST.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Iranian E-Commerce Compliance Checklist

**Project**: Kilo Fashion Commerce Lab (menswear e-commerce reference)

---

## Checklist

| # | Requirement | Status | Notes |
|---|-------------|--------|-------|
| 1 | Currency: integer Rial (1 Toman = 10 Rial) | PASS | `validateAmountRial`, `tomanToRial`, `rialToToman` integer math |
| 2 | Price formatting with Persian digits | PASS | `formatPrice` now ASCII digits; locale-aware formatting |
| 3 | Payment verification server-side | PASS | Mock adapter + server-only verify |
| 4 | Idempotent payment callbacks | PASS | Idempotency key generation |
| 5 | Email validation (Iranian format) | PASS | RFC basic regex + phone validation |
| 6 | Phone validation (Iranian mobile format) | PASS | `/^\+?[0-9]{10,15}$/` |
| 7 | Sanitization (trim, max length) | PASS | `sanitizeInput` trim + 1000 char cap |
| 8 | Privacy policy / consent (not yet drafted) | PENDING | Required before production launch |
| 9 | Cookie consent / GDPR (if targeting EU) | PENDING | Not applicable to main Iran market |
| 10 | VAT / tax calculation for Iran | PENDING | Not implemented in reference |
| 11 | Return / refund policy registration | PENDING | Refund flow mock present; policy text required |
| 12 | Enamad (e-commerce trust seal) | PENDING | Requires business application |

---

## Compliance Gate

**PASS** to proceed with localized commerce logic (Parts R, S, T):
- Currency math validated (Rial/Toman integer).
- Security validation functions pass unit tests.
- Payment flow uses mock adapter (no real money movement).
- Data validation (email/phone/sanitize) implemented and tested.

**BLOCK** for production launch until:
- Real PG sandbox credentials integrated + verified.
- Privacy policy/consent text drafted.
- VAT/return/refund policies finalized.
- Enamad certification applied.

