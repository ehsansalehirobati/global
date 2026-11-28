---
name: windows-app-launch
description: Windows application launch — launch by app id, launch by executable path, launch installed apps from Start menu, launch apps from desktop, app metadata, running app detection, launch timeout, launch with arguments, app ID lookup.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Application Launch

## Purpose

Launch Windows applications by ID, path, or metadata.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Launch by app ID | `computer-use_launch_app` | STRUCTURAL |
| Launch by path | `computer-use_launch_app` (executable path) | STRUCTURAL |
| Launch from start menu | Start menu search + click | STRUCTURAL |
| Running app detection | `computer-use_list_apps` (running_only) | OPERATIONALLY VERIFIED |
| Launch timeout | Configurable timeout | STRUCTURAL |
| Launch with args | Not exposed; via PowerShell `Start-Process` | STRUCTURAL |

## Safety

- Launching executables requires approval.
- Do not launch untrusted executables without explicit approval.