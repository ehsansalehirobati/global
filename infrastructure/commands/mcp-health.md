# Kilo mcp-health

## Description
Verify all registered MCP servers are reachable and responding to read-only calls. Useful after
config edits or MCP server restarts.

## Usage
```powershell
# From any VS Code terminal (or from the management workspace):
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\mcp-health.ps1"
```

## Behavior
Calls each registered MCP server and records response:

| MCP | Call | Expected | Verdict |
|-----|------|----------|---------|
| inssist | `inssist_account_info` | `{ active: true, username: string, proTrialDaysLeft?: number }` | OK / FAIL |
| computer-use | `computer-use_list_windows` | window list with bounds/dpi | OK / FAIL |
| openkatana | `openkatana_get_capabilities` | full tool + guide list | OK / FAIL |
| playwright | capabilities check (region test) | tool list / region error | CONNECTED-OK / CONNECTED-ONLY |
| hostinger | capabilities check (OAuth probe) | JSON response / auth error | OK / CONNECTED-ONLY |

9. Outputs a table like the `MCP_OPERATIONAL_MATRIX.md` operational matrix and updates the project's
   `mcp-health.json`.
10. Writes evidence to `MIGRATION_CHANGELOG.md`.

## Exit Codes
- 0 — all MCP servers responding (at minimum CONNECTED)
- 1 — one or more MCP servers unreachable