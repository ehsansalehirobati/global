---
name: windows-window-management
description: Windows window management — list windows, list apps, list displays, get window state, get window, activate window, close window, minimize/maximize/restore window, window bounds, DPI, focused window, idle detection.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Window Management

## Purpose

Manage and inspect open windows.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List windows | `computer-use_list_windows` | OPERATIONALLY VERIFIED |
| List apps | `computer-use_list_apps` | OPERATIONALLY VERIFIED |
| List displays | `computer-use_list_displays` | OPERATIONALLY VERIFIED |
| Get window state | `computer-use_get_window_state` | OPERATIONALLY VERIFIED |
| Get window | `computer-use_get_window` | OPERATIONALLY VERIFIED |
| Activate window | `computer-use_activate_window` | OPERATIONALLY VERIFIED |
| Close window | Not exposed as agent tool; via keyboard/alt-f4 | STRUCTURAL |
| Minimize/Maximize | Via keyboard or UI | STRUCTURAL |
| Restore | Via keyboard | STRUCTURAL |

## Safety

- Read-only discovery allowed by default.
- Window state changes require approval.

## Output

```json
{
  "windows": [
    {"id": 123456, "title": "Untitled - Notepad", "app": "notepad.exe", "x": 100, "y": 100, "width": 800, "height": 600}
  ]
}
```