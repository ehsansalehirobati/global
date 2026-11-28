# Global Resource Inventory

**Status**: IMPLEMENTED-NOT-VERIFIED  
**Source**: audit of `%USERPROFILE%\.config\kilo\`, `%USERPROFILE%\KiloResources\`,
`%USERPROFILE%\Documents\GitHub\global\`, VS Code install, extensions  
**Audit date**: 2026-11-25

## 1. Global Kilo Runtime (`%USERPROFILE%\.config\kilo\`)

| Asset | Path | Count / Detail | Status |
|-------|------|----------------|--------|
| Config | `kilo.jsonc` | 14479 B — providers, models, MCPs | DISCOVERABLE |
| Global rules | `AGENTS.md` | 3240 B | DISCOVERABLE |
| Command library | `command/` | deploy-check.md, mission-status.md, qa-full.md | CONFIGURED |
| Rules | `rules/` | fashion-commerce-rules.md | CONFIGURED |
| Skills library | `skills/` | 34 skills (fashion, ecommerce, deltadasht, playwright, api-contract, etc.) | DISCOVERABLE |
| MCP servers | `mcp-servers/` | 8 directories | CONFIGURED |
| Package manifest | `package.json` | `@kilocode/plugin` 7.4.22 | DISCOVERABLE |

### Registered MCP servers (kilo.jsonc)
| Server | Type | Enabled | Verified |
|--------|------|---------|----------|
| inssist | local (`npx -y @inssist/mcp`) | true | OPERATIONALLY VERIFIED (`inssist_account_info`) |
| computer-use | local (release exe `windows-computer-use-0.2.0-win-x64`) | true | OPERATIONALLY VERIFIED (`computer-use_list_windows`) |
| playwright | local (`@playwright/mcp@0.0.38 --extension`) | true | NOT YET VERIFIED (region-blocked) |
| openkatana | local (venv python `launch_mcp.py`) | true | OPERATIONALLY VERIFIED (`openkatana_get_capabilities`) |
| hostinger | remote (`https://mcp.hostinger.com`, oauth) | true | NOT YET VERIFIED (needs OAuth) |

### Unregistered MCP directories (duplicate / incompatible candidates)
- ComfyUI
- computer-use-cc-plugin
- desktop-control-mcp
- OpenMontage
- Windows-Computer-Use-MCP
- Windows-Computer-Use-MCP-release.zip (89.5 MB)

## 2. MCP Operational State

| Server | Instance | User | Pro Trial | Status |
|--------|----------|------|-----------|--------|
| inssist | `9a958f6b-52ea-4534-8330-a36a043bc521` | `miniroyalshop` (@miniroyalshop, business/professional) | 4 days left | OPERATIONALLY VERIFIED |
| openkatana | v0.1.3 workspace `%USERPROFILE%\.config\kilo\mcp-servers\OpenKatana\workspace` | — | — | OPERATIONALLY VERIFIED |
| computer-use | Windows | — | — | OPERATIONALLY VERIFIED |

### OpenKatana capability notes
- ffmpeg / ffprobe: `null` — not available locally
- faster-whisper / uharfbuzz / fonttools: `null` — transcription unavailable, no Whisper models cached
- Three.js 0.180.0 bundled; Blender engine supported for rendering
- 39 tools + 13 guide topics (agent, timeline, effects, comfy-models, scene3d, hdr, webgl, etc.)
- 12 recipe presets; 22 shot transitions; 27 studio fx; 13 studio looks

## 3. KiloResources (`%USERPROFILE%\KiloResources\`)

| Subdir | Contents | Status |
|--------|----------|--------|
| AutonomousMission\ | MISSION_STATE.json, TASK_QUEUE.md, EXECUTION_LOG.md, VALIDATION_REPORT.md, ERROR_LOG.md, RECOVERY.md, CHANGELOG.md | Phase 4 COMPLETE |
| backups\ | kilo.jsonc.20261125_150959.bak, mcp-servers.20261125_150959, kilo.jsonc.20261125_170024 + full config snapshot | Active |
| FashionCommerce\ | 7 research docs (ARCHITECTURE_RECOMMENDATION, FASHION_COMMERCE_MASTER, IMPLEMENTATION_ROADMAP, INTEGRATION_MATRIX, LICENSE_AUDIT, SECURITY_AUDIT, TOOL_INVENTORY); ~42 subdirs almost empty | Knowledge library |
| projects\ | fashion-commerce-lab, isolated-test-1 | Active |
| references\ | empty | Reserved |
| rules\ | empty | Reserved |
| scripts\ | empty | Reserved |
| skills\ | empty | Reserved |
| templates\ | empty | Reserved |

## 4. VS Code Environment

| Item | Detail |
|------|--------|
| Install path | `C:\Users\lenovop50\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd` |
| Extensions | kilocode.kilo-code-7.8.32-win32-x64, continue.continue-2.0.0 |
| Agent Manager session | `ses_ded212e4bffeDXXqX7EIia7ujn` |
| Project ID | `prj-05b624dc6cf0` |

## 5. Host Platform

| Item | Version |
|------|---------|
| OS | Windows 11 (win32), PowerShell 5.1 |
| Node | v22.14.0 |
| npm | 11.17.0 |
| Python | 3.14.4 |

## 6. Global Management Workspace

| Asset | Path |
|-------|------|
| Repo | `C:\Users\lenovop50\Documents\GitHub\global` (git, acd9316 Initial commit) |
| Docs | `docs/` — 8 required artifacts (see below) |
| Infrastructure | `infrastructure/core|skills|rules|agents|commands|mcp|repositories|documentation|templates|project-profiles|scripts|validation|backups|logs|project-context/` |

## 7. Missing / Empty (to be provisioned)

- `references/`, `rules/`, `scripts/`, `skills/`, `templates/` under KiloResources
- ~41 empty FashionCommerce subdirectories
- `validation/` suite not yet instantiated
- `templates/` and `project-profiles/` not yet populated
- `infrastructure/scripts/` not yet populated
