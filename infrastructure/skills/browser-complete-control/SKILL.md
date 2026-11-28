---
name: browser-complete-control
description: Complete browser automation control — Playwright/CDP/Puppeteer integration, page navigation, element interaction, DOM inspection, screenshot capture, PDF generation, download handling, cookie management, browser lifecycle, performance profiling, viewport management, reduced-motion adaptation, and secure credential handling.
metadata:
  type: skill
  domain: browser
  status: CONFIGURED
---

# Browser Complete Control

## Purpose

Provide a single, authoritative capability for comprehensive browser automation, spanning navigation, interaction, inspection, and reporting, with integration into Playwright and CDP for both desktop and headless environments.

## Operating Rules

- Never store or persist credentials from browser sessions.
- Always close browser contexts after use; prefer isolated contexts per task.
- Validate every DOM interaction against live DOM (no stale element references).
- Prefer `waitForLoadState('networkidle')` after navigation.
- Use `page.pause()` only for debugging; not in production automation.
- Feature discovery is mandatory before any operation; build a live feature matrix per browser/context.
- Playwright MCP is CONNECTED-ONLY/BLOCKED by region; use local npx playwright (verified).
- computer-use tools are available as agent tool interface, not bash commands.

## Feature Coverage Matrix

| Area | Features | Verification Level |
|------|----------|--------------------|
| Browser Lifecycle | launch, new context, new page, close, contexts, pages, browserVersion, browsers, kill | STRUCTURAL |
| Navigation | goto, back, forward, reload, waitUntil, waitForLoadState, waitForURL, waitForResponse, waitForTimeout | STRUCTURAL |
| Element Interaction | click, fill, selectOption, check, uncheck, press, hover, dragTo, scrollIntoView, tap | STRUCTURAL |
| DOM Inspection | $$$, $, textContent, innerHTML, outerHTML, innerText, outerText, getAttribute, setAttribute, evaluate, evaluateAll | STRUCTURAL |
| Screenshot | fullPage, clip, path, type (png/jpeg/webp), omitBackground, timeout, animations | STRUCTURAL |
| PDF Generation | path, format (A3/A4/A5/Letter/Legal), margin, printBackground, scale | STRUCTURAL |
| Download | waitForDownload, download, saveAs, accept, ignoreListen | STRUCTURAL |
| Cookies | getCookies, setCookies, removeCookies, clearCookies, cookie store per context | STRUCTURAL |
| Performance | performance.metrics(), timer(), frameTiming(), LCP/CLS/FID/INP measurement | STRUCTURAL |
| Viewport | setViewportSize, viewport, width, height, device-scale-factor, isMobile | STRUCTURAL |
| Reduced Motion | reducedMotionPreference, reducedMotion, prefers-reduced-motion, adapted animations | STRUCTURAL |
| Window Handling | waitForEvent('close'), waitForEvent('dialog'), waitForEvent('popup'), multiple pages | STRUCTURAL |
| Network Interception | route, fulfill, respond, abort, match, unroute, waitForRequest, waitForResponse | STRUCTURAL |
| Console Events | waitForEvent('console'), consoleMessages, log, dir, dirxml | STRUCTURAL |
| File Upload | setInputFiles, up load, choose files | STRUCTURAL |
| File Download | waitForDownload, path, suggestPath, done() | STRUCTURAL |
| Accessibility | ariaRole, ariaState, role, label, labelledBy, headingLevel, fromAT | STRUCTURAL |
| Geolocation | context.setGeolocation, latitude, longitude, accuracy | STRUCTURAL |
| User Agent | setDefaultUserAgent, userAgent, platform, acceptHeaders | STRUCTURAL |
| Wait Strategies | waitForSelector, waitForFunction, waitForTimeout, waitForLoadState, polling, timeout | STRUCTURAL |

## Automation Interfaces

- Playwright (local): `npx playwright test`, `npx playwright codegen`, `npx playwright inspect`
- Chrome DevTools Protocol (CDP): `chrome://inspect`, `devtools`, `automation`
- Puppeteer (local): `puppeteer.launch()`, `page.goto()`, etc.
- Selenium: WebDriver wire protocol (deprecated; legacy only)

## Feature Discovery Protocol

Before any operation, discover and record:

- Browser type and version (Chromium/Firefox/WebKit)
- Available CDP domains and capabilities
- Playwright browser installation status
- Available context features (geolocation, permissions, etc.)
- Permission grants (notifications, geolocation, camera, microphone)
- Reduced-motion preference of system

## Reusable Automation Operations

1. Page navigation with load waiting
2. Form filling and submission
3. Element interaction (click, fill, select)
4. DOM inspection and extraction
5. Screenshot capture (full/clip)
6. PDF generation
7. Download handling
8. Cookie management
9. Performance profiling
10. Accessibility inspection
11. Geolocation/user-agent injection

## Safety

- All browser interactions require explicit approval for credential/mutation operations.
- Never persist credentials or session tokens.
- Close contexts after use.
- Respect reduced-motion preferences.
- Playwright MCP is region-blocked; use local npx playwright only.

## Related Skills

- browser-navigation
- browser-element-interaction
- browser-dom-inspection
- browser-screenshot-pdf
- browser-download-handling
- browser-cookie-management
- browser-performance-profiling
- browser-accessibility-inspection
- browser-geolocation-injection
- browser-window-handling

## References

- https://playwright.dev/docs/api/class-playwright
- https://developer.chrome.com/docs/devtools
- https://github.com/puppeteer/puppeteer