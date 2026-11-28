# Kilo web-performance-audit

## Description
Run Core Web Vitals audit and performance budget checks on the current project. Generates a `performance-report.json` with LCP, CLS, INP metrics and budget compliance.

## Usage
```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\web-performance-audit.ps1"
```

## Behavior
1. Run `npx lighthouse --output json --preset=desktop .` if Lighthouse is available.
2. Parse LCP, CLS, INP, FCP, FID from report.
3. Compare against budgets: LCP < 2.5s, CLS < 0.1, INP < 200ms.
4. Run `npm run bundle-analysis` if available (vite-bundle-analyzer).
5. Check for preconnect/dns-prefetch in `<head>`.
6. Verify critical CSS inlining (`<style>` in `<head>` ≤ 10KB).
7. Report: ALL CLEAN → `PERFORMANCE_BUDGET_MET`, MINOR → `PERFORMANCE_BUDGET_WARNING` with details, FAIL → `PERFORMANCE_BUDGET_FAIL` with remediation list.
8. Write `performance-report.json` in the project root.

## Exit Codes
- 0 — audit complete, report written
- 1 — Lighthouse not available, report skipped
- 2 — critical budget failure (LCP > 5s or CLS > 0.25)