---
name: windows-process-management
description: Windows process management — list processes, start process, kill process, process priority, process tree, PID inspection, uptime, memory usage, handle counts, process enumeration via PowerShell Get-Process, Stop-Process, Start-Process, resource usage, process dependency tree.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Process Management

## Purpose

Inspect and manage Windows processes via PowerShell and Win32 APIs.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List processes | `Get-Process` | STRUCTURAL |
| Start process | `Start-Process` | STRUCTURAL |
| Kill process | `Stop-Process` | STRUCTURAL |
| Process priority | `Get-Process` → `PriorityClass` | STRUCTURAL |
| Process tree | `Get-CimInstance Win32_Process` | STRUCTURAL |
| Memory usage | `Get-Process` → `WorkingSet`, `PrivateMemorySize` | STRUCTURAL |
| Handle count | `Get-Process` → `HandleCount` | STRUCTURAL |
| CPU time | `Get-Process` → `CPU` | STRUCTURAL |

## Safety

- Stop-Process requires explicit approval.
- Start-Process requires explicit approval for executables.