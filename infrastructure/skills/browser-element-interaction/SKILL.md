---
name: browser-element-interaction
description: Browser element interaction — click, fill, selectOption, check, uncheck, press, hover, dragTo, scrollIntoView, tap, waitForSelector, waitForFunction, double-click, click with modifiers, waitForEvent, file upload via setInputFiles, drag and drop, keyboard shortcuts, mouse movement, wheel scroll, drag overlay elements, sticky headers.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser Element Interaction

## Purpose

Interact with page elements safely with proper waiting and state validation.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Click | `page.click(selector)` | STRUCTURAL |
| Fill input | `page.fill(selector, value)` | STRUCTURAL |
| Select option | `page.selectOption(selector, value)` | STRUCTURAL |
| Check/uncheck | `page.check/uncheck(selector)` | STRUCTURAL |
| Press keys | `page.press(selector, key)` | STRUCTURAL |
| Hover | `page.hover(selector)` | STRUCTURAL |
| Drag to | `page.dragTo(selector, target)` | STRUCTURAL |
| Scroll into view | `page.scrollIntoView()` | STRUCTURAL |
| Wait for selector | `page.waitForSelector()` | STRUCTURAL |
| Wait for function | `page.waitForFunction()` | STRUCTURAL |
| File upload | `page.setInputFiles()` | STRUCTURAL |

## Safety

- All credential entry requires explicit approval.
- File upload requires explicit path approval.
- No stale element references; re-locate before each interaction.