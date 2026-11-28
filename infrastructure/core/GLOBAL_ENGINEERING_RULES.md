# Global Engineering Rules (v1)

**Status**: CONFIGURED  
**Applies to**: every project bootstrapped into the Global Kilo Development Environment  
**Precedence**: project `AGENTS.md` > these rules > global `%USERPROFILE%\.config\kilo\AGENTS.md`

## R1 — Security & Secrets
- R1.1 Never commit secrets, API keys, tokens, or credentials.
- R1.2 Never log secrets or PII.
- R1.3 `.env` files are git-ignored in every project profile.

## R2 — Repository Isolation
- R2.1 Never modify `deltadashtnew` or `MiniRoyal` source/config to validate infrastructure.
- R2.2 Validation runs only in isolated test workspaces (`KiloResources\projects\isolated-*`).
- R2.3 Application deploys require explicit user authorization.

## R3 — Layout Containment
- R3.1 Never use `overflow-x: hidden` or `overflow-x: clip` on `<body>`/`<html>`.
- R3.2 Every layout must prove `document.documentElement.scrollWidth <= document.documentElement.clientWidth`.
- R3.3 Horizontal overflow is fixed by content/box-sizing/layout changes, not by masking.

## R4 — Accessibility & Forms
- R4.1 Every `<label htmlFor>` must bind to an existing `<input id>`, `<select id>` or `<textarea id>`.
- R4.2 Focus states are visible; contrast meets WCAG AA.
- R4.3 Respect `prefers-reduced-motion`.

## R5 — API Contract
- R5.1 `POST /auth/verify-otp` uses `otpCode` (never `code`).
- R5.2 Financial arithmetic uses BIGINT (integer minor units), never float.
- R5.3 Document sequences are atomic.

## R6 — 3D & Media
- R6.1 Never load unrelated sample models (`Duck.glb`, `BoxAnimated.glb`, `CesiumMilkTruck.glb`) as products.
- R6.2 Product 3D scenes must use the project's own assets; unknown assets fail validation.
- R6.3 Provide a non-3D fallback for reduced-motion / low-power clients.

## R7 — Typography & RTL
- R7.1 Persian/Arabic text uses the Vazirmatn stack with corrected line-height/letter-spacing.
- R7.2 Codes, numbers, and identifiers use `dir="ltr"`.

## R8 — Tooling
- R8.1 Install with `npm install --legacy-peer-deps`.
- R8.2 Run lint, typecheck (`tsc --noEmit`), and build before declaring done.
- R8.3 Playwright QA captures multi-viewport screenshots and proves containment.

## R9 — Configuration Discipline
- R9.1 Timestamped backup before any global config edit (`KiloResources\backups\<ts>\`).
- R9.2 Every config edit is recorded in `MIGRATION_CHANGELOG.md`.

## R10 — Status Honesty
- R10.1 Mark gates VERIFIED only with recorded evidence.
- R10.2 Otherwise mark IMPLEMENTED-NOT-VERIFIED or CONFIGURED.
- R10.3 Never claim human approval; agent review is not human approval.