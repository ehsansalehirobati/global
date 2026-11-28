# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\Reports\RECOVERY_GUIDE.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Recovery Guide â€” Fashion Commerce Lab

## Scope
Restoring the isolated reference implementation (`fashion-commerce-lab`) to a known-good state without touching `deltadashtnew`/`MiniRoyal`.

---

## Reset Procedure

### 1. Full Clean Clone

```powershell
cd C:\Users\lenovop50
Remove-Item -Recurse -Force .\KiloResources\projects\fashion-commerce-lab -ErrorAction SilentlyContinue
# Re-create from scaffold (mission Part P artifacts)
# OR copy from backup if preserved
```

### 2. Re-install Dependencies

```powershell
cd C:\Users\lenovop50\KiloResources\projects\fashion-commerce-lab
npm install --legacy-peer-deps
```

### 3. Verify Build + Tests

```powershell
npm run build
npx vitest run
# For Playwright:
npx vite --port 5180 --strictPort &
$env:PLAYWRIGHT_BASE_URL = 'http://localhost:5180'
npx playwright test
```

---

## Key Files to Preserve

| File | Purpose |
|------|---------|
| `src/lib/security.ts` | `validateAmountRial`, `rialToToman`, `tomanToRial`, `formatPrice`, `validateEmail`, `validatePhone`, `sanitizeInput` |
| `src/lib/cart.ts` | Inventory-capped cart + `useSyncExternalStore` snapshot cache |
| `src/lib/order-state.ts` | Order lifecycle state machine |
| `src/lib/payment.ts` | Mock payment adapter (server-side verification) |
| `src/lib/analytics.ts` | Event tracking |
| `src/lib/recommendation.ts` | Size/product/outfit recommendations |
| `src/lib/validation.test.ts` | 28 unit tests |
| `tests/lab.spec.ts` | 3 Playwright QA tests |
| `vite.config.ts` | With `/// <reference types="vitest/config" />` directive |
| `playwright.config.ts` | `baseURL` via `PLAYWRIGHT_BASE_URL` env var |
| `package.json` | Scripts: `dev`, `build`, `test` |

---

## Mission State Recovery

Mission state files at:
```
C:\Users\lenovop50\KiloResources\AutonomousMission\
  MISSION_STATE.json
  EXECUTION_LOG.md
  TASK_QUEUE.md
  ERROR_LOG.md
  RECOVERY.md
  VALIDATION_REPORT.md
  CHANGELOG.md
```

Backups at:
```
C:\Users\lenovop50\KiloResources\backups\20261125_150959\
```

---

## If Vite Cache Corrupted

```powershell
cd C:\Users\lenovop50\KiloResources\projects\fashion-commerce-lab
Remove-Item -Recurse -Force node_modules\.vite
npm run dev
```

---

## If Port Conflicts Persist

```powershell
# Kill any node on 5173-5180
Get-NetTCPConnection -LocalPort 5173,5174,5175,5176,5177,5178,5179,5180 -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }
# Restart
npx vite --port 5180 --strictPort
```

---

## Never Modify

- `C:\Users\lenovop50\Documents\GitHub\miniroyal\deltadashtnew` (reference project â€” infrastructure only)
- `C:\Users\lenovop50\Documents\GitHub\miniroyal\` (MiniRoyal â€” production code)
