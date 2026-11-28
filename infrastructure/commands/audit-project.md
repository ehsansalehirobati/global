# Kilo audit-project

## Description
Run static analysis checks on the current project to verify compliance with the Global Kilo
Engineering Rules and Coding Standards. Reports findings and proposes fixes.

## Usage
```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\audit-project.ps1"
```

## Behavior
1. Run `tsc --noEmit` if TypeScript files exist.
2. Run a lightweight lint check for overflow-x hidden/clip on body/html.
3. Check that all `<label htmlFor>` bindings exist (HTML parse).
4. Verify BIGINT-style financial fields have integer annotations.
5. Check for prohibited 3D model paths.
6. Verify no secrets in committed files (simple grep for KEY/SECRET/PASSWORD patterns).
7. Summarize findings and assign a status:
   - ALL CLEAN → `CONFIGURED`
   - MINOR → `DISCOVERABLE` with notes
   - FAIL → `CONFIGURED` with remediation list
8. Write a `audit-report.json` in the project root.

## Exit Codes
- 0 — audit complete (report written)
- 1 — project has no analyzable config
- 2 — critical secret detected (halt)