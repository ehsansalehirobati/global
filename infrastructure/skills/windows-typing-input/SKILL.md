---
name: windows-typing-input
description: Windows typing input — type text into focused element, set value via UIA ValuePattern, press keys via computer-use_press_key, key combinations, special keys, IME input, clipboard text, hotkeys, Unicode text, text replacement, and paste operations.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Typing Input

## Purpose

Type text and press keys safely.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Type text | `computer-use_type_text` | OPERATIONALLY VERIFIED |
| Set value | `computer-use_set_value` | OPERATIONALLY VERIFIED |
| Press keys | `computer-use_press_key` | OPERATIONALLY VERIFIED |
| Key combinations | Ctrl+A, Shift+letter, etc. | OPERATIONALLY VERIFIED |
| Special keys | Enter, Tab, Esc, Arrow, F1-F12 | OPERATIONALLY VERIFIED |
| Unicode text | type text with international chars | OPERATIONALLY VERIFIED |
| Clipboard | copy/paste via text | STRUCTURAL |
| Hotkeys | Win+R, Alt+F4, etc. | STRUCTURAL |

## Safety

- Typing into credential fields requires approval.
- Clipboard operations read-only by default.
- All text requires explicit approval for credential entry.