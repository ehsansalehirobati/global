# Kilo init-project

## Description
Initialize a new project with the Global Kilo Development Environment. Copies global config,
skill definitions, MCP registrations, and project-context templates into the project root.

## Usage
```powershell
# From the fresh project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\init-project.ps1" -ProjectName "MyProject"
```

## Behavior
1. Copies `kilo.jsonc` and `AGENTS.md` from `%USERPROFILE%\.config\kilo\` into project root.
2. Copies all `.md` skill definitions from `%USERPROFILE%\.config\kilo\skills\` into project `skills/`.
3. Copies project-context template from `C:\Users\lenovop50\Documents\GitHub\global\infrastructure\project-context\`.
4. Writes `MIGRATION_CHANGELOG.md` header entry.
5. Runs `kilo qa-full` equivalent mini-check (lint placeholder).
6. Reports status and next steps.

## Exit Codes
- 0 — bootstrap complete
- 1 — project root not writable
- 2 — config already exists (use --overwrite flag)