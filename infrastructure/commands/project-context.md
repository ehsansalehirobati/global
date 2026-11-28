# Kilo project-context

## Description
Dump the current project context — active skills, MCP status, lint/typecheck status, and
validation state. Used by agents to understand the project's current state and what still needs
doing.

## Usage
```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\project-context.ps1"
```

## Behavior
Outputs JSON structured as:

```json
{
  "projectName": "...",
  "globalVersion": "...",
  "status": "CONFIGURED|DISCOVERABLE|CONNECTED|OPERATIONALLY VERIFIED|END-TO-END VERIFIED",
  "skills": ["...list from kilo.jsonc..."],
  "mcp": {
    "inssist": "status",
    "computer-use": "status",
    "openkatana": "status",
    "playwright": "status",
    "hostinger": "status"
  },
  "audit": "ALL CLEAN | MINOR | FAIL",
  "validation": "pending|passed|failed",
  "lastUpdated": "ISO-8601 timestamp"
}
```

Writes to `project-context.json` in the project root.

## Exit Codes
- 0 — context dumped
- 1 — project root not found