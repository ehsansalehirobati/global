---
name: playwright-qa
description: Playwright visual QA loop for DeltaDasht — multi-viewport screenshots, contact-*.png baseline, scrollWidth/clientWidth overflow checks, DOM error capture.
---

# Playwright Visual QA Rules

**Scope**: `deltadashtnew/tests/`, `deltadashtnew/playwright.config.ts`, `deltadashtnew/screenshot-review.mts`.

## Mandatory viewports
`360px`, `390px`, `430px`, `768px`, `1024px`, `1280px`, `1440px`, `1920px`. Test both `fa` (rtl) and `en` (ltr) where applicable.

## Overflow check (root-cause)
- Assert `getComputedStyle(document.body).overflowX === "visible"`.
- Assert `document.documentElement.scrollWidth === document.documentElement.clientWidth` (0px horizontal overflow).
- Never accept `overflow-x: hidden`/`clip` masking as a pass.

## Screenshot baseline
- Capture `contact-*.png` screenshots per viewport for before/after comparison (`360–1920px`).
- Store final screenshots in `docs/design/screenshots/elite-final/`.

## Error capture
- Assert console/page errors count is `0` per viewport.
- Log result without asserting success for flows that may fail due to external portal state (e.g. E2E registration→OTP→login).

## Test command
`npx playwright test <file>` (optionally `--reporter=line`). In sandbox/test mode the server returns `demoOtpCode`; E2E tests should read it from `res.data.demoOtpCode` / `res.sandboxOtpCode`.

## When invoked
Run the full QA loop across all 8 viewports, capture screenshots, verify overflow is 0px, confirm zero console errors, and update `VALIDATION_REPORT.md` with results.
