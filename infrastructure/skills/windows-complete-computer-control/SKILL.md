---
name: windows-complete-computer-control
description: Windows desktop computer automation — window discovery, activation, clicking, typing, drag-and-drop, screenshot capture, application launch, process management, PowerShell scripting, registry access, file system automation, user context, desktop state, accessibility via UI Automation, and secure credential handling.
metadata:
  type: skill
  domain: desktop
  status: CONFIGURED
---

# Windows Complete Computer Control

## Purpose

Provide a single, authoritative capability for comprehensive Windows desktop automation via UI Automation (computer-use MCP), PowerShell, and Windows-native APIs, spanning window management, application launching, typing, clicking, dragging, screenshots, process/registry/file-system automation, and user context handling.

## Operating Rules

- All actions available as agent tools (computer-use_*), not bash commands.
- Never store or persist credentials from desktop sessions.
- Use full PowerShell cmdlet names; no `&&`, `||`, `2>/dev/null`; use `;` for sequencing.
- Validate every UIA element before clicking/typing.
- Wait for window activation before interacting.
- Feature discovery mandatory before any operation: list windows, list apps, list displays.
- desktop automation via computer-use MCP only; no external automation frameworks assumed installed.
- OS: Windows 11 Pro build 22631; PowerShell 5.1.
- GUI actions require explicit user approval for mutations (clicks on buttons, typing into forms, launching apps).
- Read-only observation (screenshots, window lists) allowed by default.

## Feature Coverage Matrix

| Area | Features | Verification Level |
|------|----------|--------------------|
| Window Discovery | list windows, list apps, list displays, get window state, activate window | OPERATIONALLY VERIFIED |
| Click | click UIA element, click point, double-click, right-click, modifier keys | OPERATIONALLY VERIFIED |
| Type Text | set value, type text, press keys | OPERATIONALLY VERIFIED |
| Drag | drag between points, drag overlay elements | STRUCTURAL |
| Screenshot | window screenshot, crop screenshot, composite screenshot | OPERATIONALLY VERIFIED |
| Launch App | launch installed app, launch by path, launch with args | STRUCTURAL |
| Process Management | list processes, kill process, start process, process priority | STRUCTURAL |
| Registry Access | registry query, registry set, registry delete | STRUCTURAL |
| File System Automation | copy, move, delete, create dir, list dir, file exists | STRUCTURAL |
| User Context | current user, user profile dir, elevated/admin check | STRUCTURAL |
| Desktop State | displays, work areas, DPI/scale, virtual screen bounds | OPERATIONALLY VERIFIED |
| Accessibility | UIA element tree, interactive elements, focus state, selection | OPERATIONALLY VERIFIED |
| Keyboard | hotkeys, key combinations, special keys, IME input | STRUCTURAL |
| Mouse | move, scroll, wheel, drag, drop | STRUCTURAL |

## Automation Interfaces

- computer-use MCP agent tools: computer-use_list_windows, computer-use_list_apps, computer-use_list_displays, computer-use_get_window_state, computer-use_activate_window, computer-use_click, computer-use_type_text, computer-use_set_value, computer-use_press_key, computer-use_screenshot, computer-use_get_window, computer-use_drag, computer-use_scroll, computer-use_launch_app, computer-use_perform_secondary_action, computer-use_server_diagnostics
- PowerShell 5.1: full cmdlet names only
- Windows Registry API via PowerShell (Get-ItemProperty, Set-ItemProperty, New-ItemProperty, Remove-ItemProperty)
- Windows File System API via PowerShell (Get-ChildItem, Copy-Item, Move-Item, Remove-Item, New-Item, Test-Path)

## Feature Discovery Protocol

Before any operation, discover and record:

- Open windows: titles, paths, native IDs, bounds, DPI
- Installed apps: app IDs, names, paths, window associations
- Displays: bounds, work areas, primary status, scale/DPI
- Desktop state: virtual screen bounds, active window, focus element

## Reusable Automation Operations

1. Window discovery and activation
2. Click on UIA elements or points
3. Type text into focused or target elements
4. Screenshot capture (full window, cropped, composite)
5. Application launch by ID or path
6. Process management
7. Registry read/write/delete
8. File system automation
9. Drag-and-drop between points/elements
10. Keyboard hotkeys and special keys
11. Mouse movement and scrolling

## Safety

- All mutation operations (clicks, types, launches, writes) require explicit user approval.
- Read-only observation (window lists, screenshots, app lists) allowed by default.
- Never bypass Windows UAC/security without explicit approval.
- No credential persistence.
- All PowerShell uses full cmdlet names; `;` for sequencing.
- Paths with spaces must be quoted.

## Related Skills

- windows-window-management
- windows-click-interaction
- windows-typing-input
- windows-screenshot-capture
- windows-app-launch
- windows-process-management
- windows-registry-access
- windows-file-system-automation
- windows-keyboard-mouse
- windows-accessibility-inspection

## References

- https://learn.microsoft.com/windows/win32/winauto/uiauto-automation
- https://learn.microsoft.com/powershell/
- https://learn.microsoft.com/windows/win32/sysinfo/computer-systems-information