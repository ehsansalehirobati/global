---
name: windows-registry-access
description: Windows registry access — read keys via Get-ItemProperty/Get-Item, write via Set-ItemProperty, create via New-Item, delete via Remove-Item, registry paths for HKCU/HKLM/HKU/HKCR, registry security descriptors, registry backup before changes, registry validation.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Registry Access

## Purpose

Read and write Windows registry keys via PowerShell.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Read key | `Get-ItemProperty` / `Get-Item` | STRUCTURAL |
| Write value | `Set-ItemProperty` | STRUCTURAL |
| Create key/value | `New-ItemProperty` / `New-Item` | STRUCTURAL |
| Delete value/key | `Remove-ItemProperty` / `Remove-Item` | STRUCTURAL |
| HKCU / HKLM / HKU / HKCR | PowerShell drives | STRUCTURAL |
| Security descriptors | PowerShell / .NET RegistrySecurity | STRUCTURAL |
| Backup before change | Export via `reg export` | STRUCTURAL |

## Safety

- All registry mutations require explicit approval.
- Backup before any change.
- Never modify HKLM system keys without elevation approval.

## Diagnostics

- Read-only `Get-ChildItem` / `Get-ItemProperty` allowed by default.
- Writes require approval.