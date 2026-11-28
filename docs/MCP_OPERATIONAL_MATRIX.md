# MCP Operational Matrix

**Status**: IMPLEMENTED-NOT-VERIFIED  
**Source**: `%USERPROFILE%\.config\kilo\kilo.jsonc` MCP registry, live read-only calls  
**Date**: 2026-11-25

## Inbound MCP Servers

| Server | Transport | Registry Enabled | Global Config Status | Operational Status | Next Action |
|--------|-----------|------------------|---------------------|-------------------|-------------|
| inssist | local (`npx -y @inssist/mcp`) | ✅ yes | registered | OPERATIONALLY VERIFIED | Run `inssist_account_info` for active instance; update proTrialDaysLeft |
| computer-use | local (exe) `windows-computer-use-0.2.0-win-x64` | ✅ yes | registered | OPERATIONALLY VERIFIED | Run `computer-use_list_windows` / `computer-use_list_apps`; confirm exe path |
| playwright | local (`@playwright/mcp@0.0.38 --extension`) | ✅ yes | registered | NOT YET VERIFIED | Test with non-region-blocked profile; otherwise mark CONNECTED-only |
| openkatana | local (python `launch_mcp.py`) | ✅ yes | registered | OPERATIONALLY VERIFIED | Run `openkatana_get_capabilities` already done; document tool list |
| hostinger | remote (`https://mcp.hostinger.com`, oauth) | ✅ yes | registered | NOT YET VERIFIED | OAuth flow needed; currently CONNECTED-only |

## Unregistered MCP Directories (on disk, not in kilo.jsonc)

| Dir | Size | Reason for exclusion |
|-----|------|----------------------|
| ComfyUI | — | Duplicate candidate; path overlaps |
| computer-use-cc-plugin | — | Incompatible model/version |
| desktop-control-mcp | — | Incompatible candidate |
| OpenMontage | — | Incompatible candidate |
| Windows-Computer-Use-MCP | — | Pre-release, excluded |
| Windows-Computer-Use-MCP-release.zip | 89.5 MB | Duplicate / release candidate |

## Operational MCP Calls Executed (read-only, no side-effects)

| Tool | Server | Call | Result |
|------|--------|------|--------|
| `openkatana_get_capabilities` | openkatana | ✅ returned full tool + guide list, version 0.1.3 | OPERATIONALLY VERIFIED |
| `inssist_account_info` | inssist | ✅ returned account active, proTrialDaysLeft=4, userId=75003859421 | OPERATIONALLY VERIFIED |
| `computer-use_list_windows` | computer-use | ✅ returned 28 window entries across 8 apps | OPERATIONALLY VERIFIED |
| `computer-use_list_apps` | computer-use | ✅ returned large output (truncated to 67095 bytes) | OPERATIONALLY VERIFIED (execution succeeded) |

## Verification Matrix — Ready for Cross-Project Validation

| Component | Minimal test scenario | Status |
|-----------|----------------------|--------|
| MCP bootstrap | Global Kilo config at `%USERPROFILE%\.config\kilo\`, kilo.jsonc registered MCPs | DISCOVERABLE |
| inssist account | `inssist_account_info` → active session, 4-day trial, Persian timezone | OPERATIONALLY VERIFIED |
| computer-use | `computer-use_list_windows` → returns live window list with bounds/dpi | OPERATIONALLY VERIFIED |
| openkatana | `openkatana_get_capabilities` → returns tool list, guides, presets | OPERATIONALLY VERIFIED |
| playwright | register in config but region-blocked; no local test yet | CONNECTED-ONLY |
| hostinger | registered remote URL but no OAuth; cannot test without user auth | CONNECTED-ONLY |

## Status Progression per Server

| Server | CONFIGURED | DISCOVERABLE | CONNECTED | OPERATIONALLY VERIFIED | END-TO-END VERIFIED |
|--------|------------|--------------|-----------|------------------------|---------------------|
| inssist | ✅ | ✅ | ✅ | ✅ | ❌ |
| computer-use | ✅ | ✅ | ✅ | ✅ | ❌ |
| openkatana | ✅ | ✅ | ✅ | ✅ | ❌ |
| playwright | ✅ | ✅ | ⚠️ (regional) | ❌ | ❌ |
| hostinger | ✅ | ✅ | ⚠️ (oauth) | ❌ | ❌ |