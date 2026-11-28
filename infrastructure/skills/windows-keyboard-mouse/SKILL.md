---
name: windows-keyboard-mouse
description: Windows keyboard and mouse automation — key combinations, hotkeys, mouse move, mouse click, mouse scroll, drag-and-drop, middle/right click, Wheel units (positive right/down), native HWND targeting, screen coordinates, image-pixel coordinates, reduce motion respect, focus-aware keypress.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Keyboard & Mouse Automation

## Purpose

Automate keyboard and mouse input on Windows desktop.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Key press | `computer-use_press_key` | OPERATIONALLY VERIFIED |
| Key combinations | Ctrl+A, Shift+letter, Win+R, etc. | OPERATIONALLY VERIFIED |
| Mouse click | `computer-use_click` (element_id/locator/x,y) | OPERATIONALLY VERIFIED |
| Double-click | `computer-use_click` (click_count: 2) | OPERATIONALLY VERIFIED |
| Right-click | `computer-use_click` (mouse_button: right) | OPERATIONALLY VERIFIED |
| Mouse scroll | `computer-use_scroll` (scrollX/scrollY) | OPERATIONALLY VERIFIED |
| Drag-and-drop | `computer-use_drag` (path of intermediate points) | STRUCTURAL |
| Wheel units | 120 = one detent; positive down/right | OPERATIONALLY VERIFIED |
| Focus-aware | Keypress only when element has focus | STRUCTURAL |

## Safety

- Clicks and keypresses require explicit approval for mutation.
- Read-only observation before actions recommended.
- Reduce motion: respect system `prefers-reduced-motion` setting.