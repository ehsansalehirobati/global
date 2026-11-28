---
name: deploy-readiness
description: Production readiness gates — lint/typecheck (tsc --noEmit), build (vite build + build-server.mjs), test suite, Playwright QA, bundle discipline.
---

# Deploy-Readiness Gates

**Scope**: `deltadashtnew` — all changes must pass these gates before considered production-ready.

## Gates
1. `npm run lint` (`tsc --noEmit`): **0 errors** required.
2. `npm run build` (`vite build && node build-server.mjs`): `dist/` + `dist-server/index.js` compile cleanly.
3. `npm test` (test suite): all tests pass.
4. `npx playwright test` QA loop: 0px horizontal overflow, 0 console errors across all 8 viewports.
5. Bundle discipline: `three` isolated in `vendor-three` chunk; authenticated portals/modals code-split via `React.lazy` + `Suspense`.

## Environment notes
- `npm install` must use `--legacy-peer-deps` (plain install fails on peer conflicts).
- Dev server: `npm run dev` → `http://localhost:3000`.
- DB seed: `npx tsx prisma/seed.ts --force`.
- Playwright: `npx playwright test tests/phase3-browser-audit.spec.ts`.

## When invoked
Run gates 1–4 after any change. Record results in `VALIDATION_REPORT.md` under `%USERPROFILE%\KiloResources\AutonomousMission\`. Block merge/deploy on any gate failure.
