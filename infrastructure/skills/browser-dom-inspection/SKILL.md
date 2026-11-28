---
name: browser-dom-inspection
description: Browser DOM inspection — $$$, $, textContent, innerHTML, outerHTML, innerText, outerText, getAttribute, setAttribute, evaluate, evaluateAll, elementHandle, JSHandle, properties, serialize to JSON, page.evaluate, frame evaluation, DOM mutation observation, shadow DOM, iframe traversal.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser DOM Inspection

## Purpose

Inspect page DOM and extract data with full evaluation capabilities.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Query single | `page.$(selector)` | STRUCTURAL |
| Query all | `page.$$(selector)` | STRUCTURAL |
| Text content | `page.textContent(selector)` | STRUCTURAL |
| Inner HTML | `page.innerHTML(selector)` | STRUCTURAL |
| Outer HTML | `page.evaluate(el => el.outerHTML)` | STRUCTURAL |
| Attribute | `page.getAttribute(selector, name)` | STRUCTURAL |
| Set attribute | `page.evaluate(el => el.setAttribute())` | STRUCTURAL |
| Evaluate | `page.evaluate(fn)` | STRUCTURAL |
| Evaluate all | `page.evaluateAll(fn)` | STRUCTURAL |
| Element handle | `page.waitForSelector()` → ElementHandle | STRUCTURAL |
| Shadow DOM | evaluate through shadow root | STRUCTURAL |
| Iframe traversal | `page.frame(selector)` | STRUCTURAL |

## Safety

- Read-only inspection preferred; mutations require approval.
- No XSS injection through evaluate without explicit approval.