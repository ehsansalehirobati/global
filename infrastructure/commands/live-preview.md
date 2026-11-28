---
description: Run live preview + visual QA on a development server (detect URL, multi-viewport screenshots, Persian RTL checks, console/network error capture, before/after report)
agent: code
model: anthropic/claude-opus-5
---

Live Preview + Visual QA Workflow

## Input

- Authorized project path (not MiniRoyal / deltadashtnew / Original Fashion Commerce Lab)
- Optional: dev command override (default: `npm run dev` / `vite` / `npm start`)
- Optional: viewport list override (default: 360,390,430,768,1024,1280,1440,1920)

## Procedure

1. **Detect dev server**
   - Read `package.json` scripts (dev / start / serve).
   - Start dev server in background.
   - Wait for ready signal (port, URL, "Local:" / "Network:" / "ready" pattern).
   - Record actual URL (`http://localhost:<port>` or hostname).

2. **Open in browser**
   - Use BrowserSkill (`bsk open <url>`) if extension connected; else Playwright MCP `browser_navigate`.
   - Use headed Chromium with isolated profile.
   - Wait for `networkidle`.

3. **Baseline capture (BEFORE)**
   - For each viewport in list: capture full-page screenshot.
   - Also capture RTL (`fa`) and LTR (`en`) if locale switching available.
   - Save as `live-preview-before-<viewport>-<locale>.png`.

4. **Visual QA checks**
   - Overflow: `document.documentElement.scrollWidth === document.documentElement.clientWidth` per viewport.
   - Console errors: 0 expected; log all.
   - Network failures: log all.
   - Persian RTL: Vazirmatn font, `dir="ltr"` on codes/numbers, line-height, letter-spacing.
   - Contrast: ≥ 4.5:1 body, ≥ 3:1 large text.
   - Spacing/nav responsive behavior.

5. **Identify defects**
   - Classify per viewport: layout / typography / color / responsive / a11y.
   - Record element, expected, actual, screenshot.

6. **Authorized fix** (if defects)
   - Apply minimal fix in authorized project.
   - Reload page.

7. **Re-capture (AFTER)**
   - Re-run baseline capture for affected viewports.
   - Save as `live-preview-after-<viewport>-<locale>.png`.

8. **Report**
   - Write `LIVE_PREVIEW_REPORT.md` with:
     - Project, URL, viewports, timestamps.
     - Overflow status per viewport (PASS/FAIL).
     - Console/network error summary.
     - Defects table (before/after).
     - Screenshot paths (before/after pairs).
     - Conclusion: ready for merge or remaining issues.

## Output

- Before/after screenshot pairs in `C:\Users\lenovop50\KiloResources\projects\<project>\live-preview-screenshots\`
- `LIVE_PREVIEW_REPORT.md` in project root or `docs/design/screenshots/<project>/`
- Artifacts referenced in `VALIDATION_REPORT.md`

## Fallback Tools

- BrowserSkill (`bsk`) if Chrome/Edge extension paired.
- Playwright MCP (`@playwright/mcp@0.0.38`).
- Local Playwright (`npx playwright`).
- computer-use MCP (visible desktop).

## Safety

- Authorized project only.
- No production deployment.
- No secrets in screenshots/reports.
- Explicit approval before code modifications.