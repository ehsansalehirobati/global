---
name: windows-accessibility-inspection
description: Windows accessibility inspection — UIA element tree, control types (Button, Edit, List, Window, Text, Hyperlink, CheckBox, ComboBox, RadioButton, Slider, Tab, Tree, Menu), automation IDs, names, roles, focus state, selection state, element indices, interactive_only filtering, control type filters, max_depth filtering, include_document_text, text_format (tree/elements/both).
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Accessibility Inspection

## Purpose

Inspect Windows UI Automation element tree for accessibility testing and automation targeting.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Full UIA tree | `computer-use_get_window_state` (include_text: true) | OPERATIONALLY VERIFIED |
| Interactive elements only | `interactive_only: true` | OPERATIONALLY VERIFIED |
| Control type filter | `control_types` array | OPERATIONALLY VERIFIED |
| Max depth | `max_depth` param | OPERATIONALLY VERIFIED |
| Document text | `include_document_text` | OPERATIONALLY VERIFIED |
| Text format | tree/elements/both | OPERATIONALLY VERIFIED |
| Focus state | focused element detection | OPERATIONALLY VERIFIED |
| Selection state | selection metadata | OPERATIONALLY VERIFIED |
| Element indices | traversal indices | OPERATIONALLY VERIFIED |

## Safety

- Read-only inspection; no mutations.
- No sensitive text logging without approval.