# Project Bootstrap Guide

**Status**: IMPLEMENTED-NOT-VERIFIED  
**Target**: Fresh empty workspace (not MiniRoyal/deltadashtnew/FashionCommerce-Lab)  
**Date**: 2026-11-25

## Purpose

Provide a deterministic, repeatable bootstrap process for any new project that wishes to operate
under the Global Kilo Development Environment. A bootstrap project must:

1. Accept the global environment as a git submodule or referenced dependency
2. Run the global bootstrap script to wire config, skills, MCP registrations, and agent instructions
3. End with a validated environment at `CONFIGURED` → `DISCOVERABLE` → `CONNECTED` → `OPERATIONALLY VERIFIED` → `END-TO-END VERIFIED`

## Bootstrap Steps

### Step 1 — Initialize the Global Workspace

```powershell
# In the fresh project repo, add as git submodule
git submodule add https://github.com/lenovop50/global.git .kilo/global

# Or copy the infrastructure skeleton from the management workspace
Copy-Item -Recurse -LiteralPath "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\*" -Destination ".kilo\infrastructure\"

# Or symlink the infrastructure dirs
New-Item -ItemType Junction -Path ".kilo\global" -Target "C:\Users\lenovop50\Documents\GitHub\global"
```

### Step 2 — Wire Global Config

```powershell
# Copy global config into project (merge with project-specific overrides)
Copy-Item -LiteralPath "C:\Users\lenovop50\.config\kilo\kilo.jsonc" "kilo.jsonc"
Copy-Item -LiteralPath "C:\Users\lenovop50\.config\kilo\AGENTS.md" "AGENTS.md"
```

### Step 3 — Bootstrap Skills

```powershell
# Global skills library is at %USERPROFILE%\.config\kilo\skills\
# Reference them from the project's kilo.jsonc under `provides.skills[]`

# Or copy skill definitions into project skills dir
Copy-Item -Path "C:\Users\lenovop50\.config\kilo\skills\*.md" "skills\"
```

### Step 4 — Register MCP Servers

Project `kilo.jsonc` must list MCP servers under the `mcp` key that match the global registry:
- `inssist`, `computer-use`, `playwright`, `openkatana`, `hostinger` (same registry entries)
- Project may add local MCP servers as needed

### Step 5 — Run the Global Init Script

```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\scripts\bootstrap-project.ps1" -ProjectName "MyProject"
```

### Step 6 — Validate Environment

After bootstrap runs, verify the status ladder:

```
CONFIGURED  —  global config present, skills present, MCP registry entries read
DISCOVERABLE  —  Kiloscan / kilo-agent scan reports all skills/MCP/tools resolvable
CONNECTED  —  live MCP calls return results (inssist ping, computer-use windows list, openkatana capabilities)
OPERATIONALLY VERIFIED  —  read-only calls on each server succeed with expected payload
END-TO-END VERIFIED  —  3-scenario validation passes in isolated test workspace
```

## Bootstrap Script Skeleton (`scripts\bootstrap-project.ps1`)

```powershell
param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectName,

    [string]$BaseConfig = "C:\Users\lenovop50\.config\kilo",
    [string]$GlobalWorkspace = "C:\Users\lenovop50\Documents\GitHub\global"
)

# 1. Copy global config into project
Copy-Item -LiteralPath "$BaseConfig\kilo.jsonc" "$PWD\kilo.jsonc"
Copy-Item -LiteralPath "$BaseConfig\AGENTS.md" "$PWD\AGENTS.md"

# 2. Copy skill definitions
Copy-Item -Path "$BaseConfig\skills\*.md" "$PWD\skills\"

# 3. Initialize MCP registrations (project may extend)
#    — ensure global MCP entries are referenced

# 4. Set up project-context template
Copy-Item -Path "$GlobalWorkspace\infrastructure\project-context\*" "$PWD\project-context\"

# 5. Run quick validation checks
Write-Host "Bootstrap complete for $ProjectName"
Write-Host "Run: kilo deploy-check to verify; kilo qa-full to QA"
```

## Validation After Bootstrap

Run the **cross-project validation** suite (3 scenarios, isolated empty workspace):

1. **Simple Web App** — basic HTML/CSS/JS project with Kilo agent integration
2. **API / Backend** — NestJS/Prisma project with Prisma schema, BIGINT financial fields
3. **E-commerce Product Page** — product page with variant selectors, price, add-to-cart

Each scenario validates: lint passes, tsc --noEmit passes, Playwright E2E passes (basic a11y,
overflow-proofing), Vite build succeeds, and no secrets leak.

## Recovery

If bootstrap fails or corrupts config, restore from the most recent timestamped backup in
`%USERPROFILE%\KiloResources\backups\<timestamp>\`.

## Recovery Guide Reference

See `docs\RECOVERY_GUIDE.md` for detailed recovery procedures.