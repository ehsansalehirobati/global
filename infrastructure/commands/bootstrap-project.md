# Kilo bootstrap-project

## Description
Full bootstrap for a new project. Wrapper that calls init-project, then validates, then runs
the validation suite. Intended to be called once per new project.

## Usage
```powershell
# From the fresh project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\bootstrap-project.ps1" -ProjectName "MyProject"
```

## Behavior
1. Calls `init-project -ProjectName "$ProjectName"`.
2. Calls `audit-project` and halts on critical findings (secrets, prohibited patterns).
3. Runs the cross-project validation suite (3 scenarios) in an isolated temp workspace.
4. After successful validation, promotes the environment status from `CONFIGURED` to `OPERATIONALLY VERIFIED`.
5. Writes final entries in `MIGRATION_CHANGELOG.md`.
6. Reports success and next steps.

## Exit Codes
- 0 — bootstrap complete, environment OPERATIONALLY VERIFIED
- 1 — init or audit failed
- 2 — validation failed
- 3 — project root not writable