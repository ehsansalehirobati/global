---
name: windows-click-interaction
description: Windows click interaction — click UIA element, click point, double-click, right-click, modifier keys (Ctrl/Alt/Shift), click count, click at image pixels with screenshotId, click on live UIA tree elements by locator/name/automationId/controlType.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Click Interaction

## Purpose

Click on UI elements and screen points safely.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Click element | `computer-use_click` (element_id/locator) | OPERATIONALLY VERIFIED |
| Click point | `computer-use_click` (x,y) | OPERATIONALLY VERIFIED |
| Double-click | `computer-use_click` (click_count: 2) | OPERATIONALLY VERIFIED |
| Right-click | `computer-use_click` (mouse_button: right) | OPERATIONALLY VERIFIED |
| Click with modifiers | `computer-use_press_key` + `computer-use_click` | STRUCTURAL |
| Click on image pixels | `computer-use_click` (screenshotId) | OPERATIONALLY VERIFIED |
| Click by locator | name, automationId, controlType | OPERATIONALLY VERIFIED |

## Safety

- Button clicks on forms require explicit approval.
- Read-only observation before clicking recommended.