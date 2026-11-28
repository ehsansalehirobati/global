# Kilo web-accessibility-audit

## Description
Run WCAG 2.1 AA accessibility audit on the current project. Generates an `accessibility-report.json` with violations, severity, and WCAG references.

## Usage
```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\web-accessibility-audit.ps1"
```

## Behavior
1. Run `npx axe-core` or `jest-axe` if available.
2. Parse violations by WCAG 2.1 category (A/AA/AAA) and type (color-contrast, aria-role, focus-management, etc.).
3. Map each violation to WCAG success criterion number.
4. Calculate compliance score: (passed checks / total checks) × 100.
5. Check: single `<h1>`, `<label htmlFor>` bindings, focus order, color contrast ratios.
6. Report: ALL CLEAN → `ACCESSIBILITY_AA`, MINOR → `ACCESSIBILITY_AA_WARNING` with violation list, FAIL → `ACCESSIBILITY_NON_COMPLIANT` with remediation priority.
7. Write `accessibility-report.json` in the project root.

## Exit Codes
- 0 — audit complete, report written
- 1 — axe/jest-axe not available, basic HTML parse only
- 2 — critical WCAG AA violations detected