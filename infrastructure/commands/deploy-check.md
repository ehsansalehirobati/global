---
description: Run the deploy-readiness gate sequence for DeltaDasht (lint, typecheck, build, test, playwright QA)
agent: code
model: anthropic/claude-opus-5
---

Run the deploy-readiness gates against the current project:
1. `npm run lint` (expects `tsc --noEmit`, 0 errors)
2. `npm run build` (expects `vite build && node build-server.mjs`)
3. `npm test`
4. `npx playwright test`

If all pass, mark deploy-readiness gates VERIFIED in `%USERPROFILE%\KiloResources\AutonomousMission\VALIDATION_REPORT.md`. If any fail, report exact failures and stop. Use `;` for command sequencing (PowerShell). Never use `&&` or bash-only syntax.
