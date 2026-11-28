# Kilo recovery-resume

## Description
Resume from a failed state after config recovery or MCP failure. Restores from the latest
timestamped backup and re-verifies the environment.

## Usage
```powershell
# From the project or management workspace:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\recovery-resume.ps1"
```

## Behavior
1. Finds the latest timestamped backup in `%USERPROFILE%\KiloResources\backups\`.
2. Restores `kilo.jsonc`, `AGENTS.md`, skills, rules, command definitions from backup.
3. Re-runs `mcp-health` to verify all servers.
4. Re-runs `audit-project` to confirm compliance.
5. Re-promotes status ladder as appropriate.
6. Writes a `recovery-resume-entry` in `MIGRATION_CHANGELOG.md`.

## Exit Codes
- 0 — recovered and verified
- 1 — backup not found or restore failed
- 2 — verification failed after restore