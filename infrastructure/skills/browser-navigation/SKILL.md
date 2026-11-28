---
name: browser-navigation
description: Browser navigation — goto, back, forward, reload, waitUntil, waitForLoadState, waitForURL, waitForResponse, waitForTimeout, reload with retry, navigation timeout handling, error handling, console messages, network idle waiting, viewport changes, history traversal, page lifecycle events.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser Navigation

## Purpose

Navigate browser pages with full load waiting, error handling, and retry strategies.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Goto URL | `page.goto(url, { waitUntil, timeout })` | STRUCTURAL |
| Go back | `page.goBack()` | STRUCTURAL |
| Go forward | `page.goForward()` | STRUCTURAL |
| Reload | `page.reload({ waitUntil, timeout })` | STRUCTURAL |
| Wait for load state | `await page.waitForLoadState('networkidle')` | STRUCTURAL |
| Wait for URL | `await page.waitForURL(/pattern/)` | STRUCTURAL |
| Wait for response | `await page.waitForResponse(/pattern/)` | STRUCTURAL |
| Wait for timeout | `await page.waitForTimeout(ms)` | STRUCTURAL |
| Navigation retry | Exponential backoff + max retries | STRUCTURAL |

## Navigation Strategies

```js
await page.goto('https://example.com', {
  waitUntil: 'networkidle',
  timeout: 30000
});
```

## Safety

- Navigation timeouts require explicit approval for extended waits.
- Console errors are captured but not fatal unless approved.