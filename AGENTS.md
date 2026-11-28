# Global Agent Instructions (Loaded for All Projects)

**Source**: `~/.config/kilo/AGENTS.md` — lowest-precedence global instructions; project-level AGENTS.md can override.

## Universal Constraints
- **Never** commit secrets, API keys, tokens, or credentials.
- **Never** modify `deltadashtnew`/`MiniRoyal` to validate infrastructure — use isolated test projects.
- **Never** use `overflow-x: hidden` or `overflow-x: clip` on `<body>`/`<html>` to mask layout issues.
- **Never** load unrelated sample 3D models (`Duck.glb`, `BoxAnimated.glb`, `CesiumMilkTruck.glb`) as products.
- **Always** bind `<label htmlFor>` to `<input id>` / `<select id>` / `<textarea id>`.
- **Always** prove natural layout containment: `document.documentElement.scrollWidth <= document.documentElement.clientWidth`.
- **Always** use `otpCode` (not `code`) for `POST /auth/verify-otp`.
- **Always** use `npm install --legacy-peer-deps` (plain install fails on peer conflicts).

## Command Hygiene (Windows PowerShell 5.1)
- No `&&` / `||` / `2>/dev/null` — use `;` for sequencing.
- Use full cmdlet names (`Get-ChildItem`, `Set-Content`, `Remove-Item`, `New-Item`).
- Quote paths with spaces: `Remove-Item -LiteralPath "path with spaces\file.txt"`.

## Mission State
- Persistent mission state lives at `%USERPROFILE%\KiloResources\AutonomousMission\` (MISSION_STATE.json, EXECUTION_LOG.md, TASK_QUEUE.md, ERROR_LOG.md, RECOVERY.md, VALIDATION_REPORT.md, CHANGELOG.md).
- Before any config edit: create timestamped backup in `%USERPROFILE%\KiloResources\backups\`.

## Validation Evidence
- Record lint/typecheck/test/playwright results in `VALIDATION_REPORT.md` with timestamps.
- Mark gates VERIFIED only after evidence exists; IMPLEMENTED-NOT-VERIFIED otherwise.

## Skill & Rule Application
- Load `deltadasht-design-system` for any DeltaDasht UI work.
- Load `deltadasht-rules` for any DeltaDasht API/layout change.
- Load `persian-rtl` for any Persian/Arabic text.
- Load `threejs-cinematic` for Three.js or scroll-film components.
- Load `playwright-qa` for visual QA.
- Load `api-contract` for NestJS/Prisma API changes.
- Load `deploy-readiness` before declaring production readiness.

## Fashion Commerce Skills (Menswear E-Commerce Ecosystem)
- Load `mens-fashion-commerce-engineering` for ANY task in the menswear e-commerce ecosystem.
- Sub-skills: fashion-store-architecture, fashion-product-catalog, fashion-variant-inventory, fashion-size-recommendation, fashion-outfit-builder, fashion-storefront-design, fashion-product-page-design, fashion-checkout-engineering, iranian-payment-gateway-engineering, iranian-ecommerce-compliance, ecommerce-security-engineering, fashion-ecommerce-seo, ecommerce-analytics, ai-sales-assistant, ecommerce-customer-support, social-commerce-automation, product-photography-studio, ecommerce-image-pipeline, 3d-fashion-product-visualization, ecommerce-search-engineering, ecommerce-performance, ecommerce-accessibility, ecommerce-testing, ecommerce-production-readiness, ecommerce-conversion-optimization, fashion-content-generation.

## When to Ask (Question Tool)
- Ambiguous instructions or implementation choices.
- User decisions needed on direction.
- Confirm before destructive or non-reversible actions.

## /ultra — ULTRA Intelligence Protocol Integration

**Status**: Always-on via global AGENTS.md; full protocol activates on explicit `/ultra` invocation or when `ultra-engineering` skill is loaded.

**Concise always-on rules** (applies to all Kilo sessions):

- **Task classification**: Classify complexity before acting; Simple needs concise rules, Moderate+ needs a plan with acceptance criteria, Complex/Critical needs explicit planning and verification.
- **Requirement preservation**: Preserve existing functionality, routes, workflows and data structures; avoid unnecessary rewrites; use existing project conventions.
- **Evidence-based reasoning**: Do not claim verified without recorded evidence; distinguish facts from assumptions; check versions, compatibility and maintenance; never invent repositories, packages or APIs.
- **Efficient context usage**: Retrieve only relevant files and skills; summarize long outputs; keep decisions/constraints accessible; reuse existing documentation; preserve project-specific context.
- **Tool discovery and verification**: Discover actual tool schemas before use; prefer installed/verified tools; check operational status; handle timeouts and auth failures explicitly; never invent successful tool execution.
- **Root-cause analysis**: Identify root cause before fixing; prefer minimal maintainable changes; run tests and inspect actual results; fix regressions; never replace working functionality with incomplete implementations.
- **Test-driven verification**: Run appropriate tests; inspect actual test results; fix discovered regressions; report exactly what changed and verified; do not claim PASS based on assumptions.
- **Honest status reporting**: Use PASS only when directly tested and verified; PARTIAL when some functionality works but requirements incomplete; BLOCKED when documented external limitation prevents progress; NOT TESTED when implemented but not verified; FAIL when verification failed.
- **No fabricated results**: Never fabricate stock/price/status, code outputs, test results or verification evidence.
- **Approval before destructive/sensitive**: Obtain explicit approval before destructive production actions, credential exposure, config edits that affect others, or irreversible operations.

**Full protocol**: The complete ULTRA Intelligence & Engineering Protocol is stored in the `ultra-engineering` skill (loaded explicitly via `/ultra`). The canonical source is the skill's SKILL.md — do not duplicate into other files; reference this skill instead.

**Skill activation**: When task is Complex or Critical, or when user invokes `/ultra`, the `ultra-engineering` skill loads and the full protocol (sections A–H) applies.

---

**Source**: `~/.config/kilo/skills/ultra-engineering` — lowest precedence; project-level skill can override. Always verify against the canonical skill SKILL.md for the complete protocol.