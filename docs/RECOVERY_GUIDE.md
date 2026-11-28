# Recovery Guide — Global Kilo Development Environment

**Status**: IMPLEMENTED-NOT-VERIFIED  
**Scope**: Configuration recovery, MCP failure, skill corruption, validation failure  
**Date**: 2026-11-25  
**Source**: Global Kilo Development Environment (infra), see Migration Gap Closure

## 1. Recovery Principles

| Rule | Rationale |
|------|-----------|
| Backups before every config edit | Precedent established (2026-11-25 17:00:24 snapshot) |
| Timestamped backups in `%USERPROFILE%\KiloResources\backups\<timestamp>\` | Chronological restoration |
| Never modify app repos during validation | Protects MiniRoyal / deltadashtnew / FashionCommerce Lab |
| Never commit secrets | Prevents credential leakage into backups |
| Read-only MCP calls only for verification | No side-effects during recovery testing |

## 2. Backup Locations

| Source | Backup Path |
|--------|-------------|
| Global Kilo config | `%USERPROFILE%\KiloResources\backups\<timestamp>\kilo.jsonc.<timestamp>.bak` |
| Global AGENTS.md | `%USERPROFILE%\KiloResources\backups\<timestamp>\AGENTS.md.<timestamp>.bak` |
| MCP servers dir | `%USERPROFILE%\KiloResources\backups\<timestamp>\mcp-servers.<timestamp>\` |
| Skills dir | `%USERPROFILE%\KiloResources\backups\<timestamp>\skills.<timestamp>\` |
| Rules dir | `%USERPROFILE%\KiloResources\backups\<timestamp>\rules.<timestamp>\` |
| Command dir | `%USERPROFILE%\KiloResources\backups\<timestamp>\command.<timestamp>\` |
| Global management workspace | Git commit history in `C:\Users\lenovop50\Documents\GitHub\global` |

## 3. Recovery Scenarios

### Scenario A — Corrupt kilo.jsonc

```powershell
# 1. Find latest backup
$backups = Get-ChildItem -LiteralPath "%USERPROFILE%\KiloResources\backups\" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
$latest = $backups.FullName

# 2. Restore kilo.jsonc
Copy-Item -LiteralPath "$latest\kilo.jsonc*" -Destination "%USERPROFILE%\.config\kilo\"

# 3. Verify MCP registrations parse
Get-Content "%USERPROFILE%\.config\kilo\kilo.jsonc"

# 4. Verify live MCP
inssist_account_info
computer-use_list_windows
openkatana_get_capabilities
```

### Scenario B — Deleted global skills directory

```powershell
$backups = Get-ChildItem -LiteralPath "%USERPROFILE%\KiloResources\backups\" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
Copy-Item -Recurse -LiteralPath "$backups\skills.*" -Destination "%USERPROFILE%\.config\kilo\"

# Verify skill count
(Get-ChildItem "%USERPROFILE%\.config\kilo\skills\" -Recurse -File).Count
```

### Scenario C — MCP server unresponsive (inssist / computer-use / openkatana / playwright / hostinger)

1. Check MCP server process / exe exists:
   - inssist: `npx -y @inssist/mcp` requires npm
   - computer-use: `.../Windows-Computer-Use-MCP-release/windows-computer-use-0.2.0-win-x64/ComputerUseMcp.exe`
   - openkatana: `.../OpenKatana/.venv/Scripts/python.exe` + `launch_mcp.py`
   - playwright: `@playwright/mcp@0.0.38 --extension`
   - hostinger: remote `https://mcp.hostinger.com` — requires OAuth

2. Re-read MCP registry:
   - `%USERPROFILE%\.config\kilo\kilo.jsonc`

3. Re-run status ladder:
   - CONFIGURED → DISCOVERABLE → CONNECTED → OPERATIONALLY VERIFIED

4. If OAuth failure (hostinger): wait for user to complete auth; do not attempt unattended login.

### Scenario D — Validation failure (lint / tsc / Playwright)

1. Record failure in `docs\validation\` artifacts
2. Fix in an isolated project workspace
3. Re-run cross-project validation (3 scenarios)
4. Do not push changes to app repos during validation

### Scenario E — Mission state loss

| File | Path | Recovery source |
|------|------|-----------------|
| MISSION_STATE.json | `%USERPROFILE%\KiloResources\AutonomousMission\` | Re-read from disk |
| TASK_QUEUE.md | `%USERPROFILE%\KiloResources\AutonomousMission\` | Re-read from disk |
| VALIDATION_REPORT.md | `%USERPROFILE%\KiloResources\AutonomousMission\` | Re-read from disk |
| Recovery.md | `%USERPROFILE%\KiloResources\AutonomousMission\` | Re-read from disk |
| CHANGELOG.md | `%USERPROFILE%\KiloResources\AutonomousMission\` | Re-read from disk |

## 4. Restoration Order

1. Stop active sessions / close pending operations
2. Restore from latest backup (`backups\<timestamp>\`)
3. Re-verify status ladder across all 5 MCP servers
4. Re-run bootstrap validation (3 scenarios)
5. Update `MIGRATION_CHANGELOG.md` with recovery event
6. Re-run `mission-status` command to confirm alignment

## 5. Status Reset After Recovery

| Component | Reset to |
|-----------|----------|
| All MCP servers | CONFIGURED |
| All skills | DISCOVERABLE |
| Global config | CONFIGURED |
| All validation results | CLEARED (re-run required) |
| Mission state | UNCHANGED (source of truth on disk) |

## 6. Prevention

- Never edit `%USERPROFILE%\.config\kilo\` without first running the backup step
- Never commit secrets
- Never use `overflow-x: hidden/clip` on body/html (layout containment proof required)
- Never load sample 3D models as products
- Always use `npm install --legacy-peer-deps`
- Always bind `<label htmlFor>` ↔ `id`
- Always use `otpCode` for verify-otp
- Always prove `scrollWidth <= clientWidth`