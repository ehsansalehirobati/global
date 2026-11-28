# Global Kilo Development Environment — Architecture

**Status**: IMPLEMENTED-NOT-VERIFIED
**Owner**: Kilo (autonomous) with user oversight
**Workspace root**: `C:\Users\lenovop50\Documents\GitHub\global`
**Global runtime config**: `C:\Users\lenovop50\.config\kilo\`
**Knowledge root**: `C:\Users\lenovop50\KiloResources\`
**Mission state**: `C:\Users\lenovop50\KiloResources\AutonomousMission\`

## 1. Purpose

Establish a **permanent, global Kilo Code development environment** that is independent of any
single application repository (MiniRoyal, deltadashtnew, Fashion Commerce Lab). Every future
project — personal, client, or experimental — bootstraps into a known-good Kilo context and may
reuse the global skill / MCP / rule / command library.

## 2. Design Principles

Inherited from the Global Agent Instructions and enforced as hard invariants:

| # | Invariant | Enforcement |
|---|-----------|------------|
| 1 | Never commit secrets, API keys, tokens, credentials | Code review + secret scan |
| 2 | Never modify `deltadashtnew` / `MiniRoyal` source or project config to validate infrastructure | Isolated test projects only |
| 3 | Never use `overflow-x: hidden` / `overflow-x: clip` on `<body>`/`<html>` | Lint rule + design system |
| 4 | Never load unrelated sample 3D models (`Duck.glb`, `BoxAnimated.glb`, `CesiumMilkTruck.glb`) as products | Product context validation |
| 5 | Always bind `<label htmlFor>` ↔ `<input id>` / `<select id>` / `<textarea id>` | Lint + a11y QA |
| 6 | Prove natural layout containment: `document.documentElement.scrollWidth <= document.documentElement.clientWidth` | Playwright QA check |
| 7 | Use `otpCode` (not `code`) for `POST /auth/verify-otp` | API contract tests |
| 8 | Use `npm install --legacy-peer-deps` (plain install fails on peer conflicts) | Bootstrap scripts |
| 9 | Before any config edit: timestamped backup in `%USERPROFILE%\KiloResources\backups\` | Recovery workflow |
| 10 | Never commit secrets / never modify MiniRoyal-style apps during validation | Isolation enforcement |

Plus domain invariants: Persian-first RTL typography (Vazirmatn), Three.js cinematic sequencing
(studio IBL, motion damping, reduced-motion), Playwright multi-viewport QA (contact-*.png baselines,
scrollWidth checks, DOM error capture), NestJS/Prisma API contract (BIGINT financial arithmetic,
atomic document sequences).

## 3. Layered Architecture

```
Layer 5 — Global Management Workspace   C:\Users\lenovop50\Documents\GitHub\global
         docs/  infrastructure/  templates/  scripts/  validation/  backups/  logs/
         (this repository — source of truth for the GLOBAL ENVIRONMENT itself)

Layer 4 — Global Operational State     %USERPROFILE%\KiloResources\
         AutonomousMission\  backups\  FashionCommerce\  projects\  references\  rules\  scripts\  skills\  templates\

Layer 3 — Global Knowledge Library      %USERPROFILE%\KiloResources\FashionCommerce\
         (research docs, repository catalog, audits)

Layer 2 — Global Runtime Config         %USERPROFILE%\.config\kilo\
         kilo.jsonc  AGENTS.md  command/  rules/  skills/  mcp-servers\  package.json

Layer 1 — Global Runtime Execution       VS Code extension, MCP servers, Agent Manager

Layer 0 — Host Platform                 Windows 11, PowerShell 5.1, Node 22.14.0, npm 11.17.0, Python 3.14.4
```

## 4. Required Global Directory Structure

```
<user>\Documents\GitHub\global\
├── docs\                     # The 8 required global-environment artifacts (see deliverable list)
├── infrastructure\
│   ├── core\                 # engineering rules, coding standards, agent operating instructions
│   ├── skills\               # canonical global skill sources
│   ├── rules\                # global engineering rules
│   ├── agents\               # global agent definitions
│   ├── commands\             # global slash-command sources
│   ├── mcp\                  # global MCP registry entries
│   ├── repositories\         # mirrored repository inventory
│   ├── documentation\        # living documentation
│   ├── templates\            # project bootstrap templates
│   ├── project-profiles\     # per-project-type profiles
│   ├── scripts\              # management + validation scripts
│   ├── validation\           # cross-project validation suite + artifacts
│   ├── backups\              # timestamped backups
│   ├── logs\                 # operational logs
│   └── project-context\     # per-project context templates
├── templates\
├── scripts\
├── validation\
└── backups/
```

## 5. Status Ladder

Every component of the global environment is classified into exactly one status:

| Status | Meaning |
|--------|---------|
| `CONFIGURED` | Declared in global config / architecture, files in place |
| `DISCOVERABLE` | Discoverable by Kilo agent (path, tool, skill resolvable) |
| `CONNECTED` | Runtime connection verified (MCP ping, tool list returned) |
| `OPERATIONALLY VERIFIED` | Real read-only call executed and responded correctly |
| `END-TO-END VERIFIED` | Full user-facing flow validated in isolated test project |

## 6. Boundaries

- The global environment **owns agent/infrastructure tooling**, not application source code.
- Validation must use an **isolated empty workspace**, never MiniRoyal, deltadashtnew, or Fashion
  Commerce Lab during infrastructure phases.
- No application is deployed; no paid operation is authorized.

## 7. Current Phase

Phase 5 — **GLOBAL ENVIRONMENT CONSTRUCTION**: audit complete, directory skeleton created, backups
taken, read-only MCP calls verified. Next: write artifacts, add commands, run 3-scenario validation.
