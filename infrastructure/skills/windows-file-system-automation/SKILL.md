---
name: windows-file-system-automation
description: Windows file system automation — list directories, copy files, move files, delete files, create directories, rename, check existence, permissions (ACL), attributes, path handling, temp file management, path validation, safe deletion patterns, recursion control.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows File System Automation

## Purpose

Automate Windows file system operations via PowerShell.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List directory | `Get-ChildItem` | STRUCTURAL |
| Copy file | `Copy-Item` | STRUCTURAL |
| Move file | `Move-Item` | STRUCTURAL |
| Delete file | `Remove-Item` | STRUCTURAL |
| Create dir | `New-Item -ItemType Directory` | STRUCTURAL |
| Rename | `Rename-Item` | STRUCTURAL |
| Check existence | `Test-Path` | STRUCTURAL |
| Permissions/ACL | `Get-Acl` / `Set-Acl` | STRUCTURAL |
| Attributes | `Get-Item` / `Set-Item` | STRUCTURAL |

## Safety

- Deletion requires approval; avoid recursive deletion without approval.
- Path validation before operations.
- Use `-WhatIf` for dry-run where supported.

## Diagnostics

- `Get-ChildItem -Recurse`, `Get-ChildItem -Force`, `Test-Path`, `Get-Acl`, `Get-Item -Force`.