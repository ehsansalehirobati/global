---
name: live-site-preview
description: Live website preview + visual design inspection workflow — detect dev server URL, open visible browser, multi-viewport screenshots (desktop/tablet/mobile), Persian RTL typography/overflow/spacing/contrast/nav inspection, console+network error capture, visual defect identification, authorized code modification, reload/retest, before/after screenshot report.
metadata:
  type: skill
  domain: browser
  status: IN_PROGRESS
---

# Live Site Preview

## Purpose

Run an end-to-end visual QA + live preview loop against a development server using the browser automation stack (BrowserSkill / Playwright MCP / local Playwright), producing before/after evidence.

## Required Inputs

1. Target repo (authorized project only — never MiniRoyal / deltadashtnew / Original Fashion Commerce Lab).
2. Dev command (dev / start / serve).
3. Framework (Vite / Next / Nuxt / Laravel / Livewire / Static).

## Step 1 — Detect Dev Server

| Source | Method |
|--------|--------|
| Package.json | `scripts.dev` / `start` / `preview` |
| `vite.config` / `next.config` | port from config |
| `C:\Users\lenovop50\KiloResources\projects\test-dispose-browser` (isolated demo) | fixed dev server |

- Read actual URL: `http://localhost:<port>` or non-local hostname.
- Never guess; confirm via logs / HTTP probe.

## Step 2 — Open in Browser

- Use BrowserSkill (`bsk open <url>`) or Playwright MCP `browser_navigate`.
- For visible operation: use headed Chromium profile.
- Isolated profile per task (no shared cookies).

## Step 3 — Multi-Viewport Screenshot

Viewports: `360px, 390px, 430px, 768px, 1024px, 1280px, 1440px, 1920px`.

- RTL (`fa`) and LTR (`en`) variants where applicable.
- Capture before/after pairs.

## Step 4 — Persian RTL + Design Checks

- Font stack: Vazirmatn (or project font); line-height, letter-spacing, `dir="ltr"` on codes/numbers.
- Typography scale check (heading/body/meta).
- Spacing rhythm (token-based, no magic px unless token).
- Contrast ratio ≥ 4.5:1 (WCAG AA) for body text; ≥ 3:1 for large text.
- Nav layout/collapse at each viewport.

## Step 5 — Overflow & Error Capture

- Assert `document.documentElement.scrollWidth === document.documentElement.clientWidth` (0px horizontal overflow).
- Never accept `overflow-x: hidden` / `clip` as pass — fix root cause.
- Capture console errors and page errors: must be 0 for pass; log otherwise.
- Network: capture failed requests / console-network errors; log without failing isolated pages on external flakiness.

## Step 6 — Visual Defect Identification

- Screenshot diff or visual hierarchy review.
- Classify: layout, typography, color/contrast, responsive, a11y.
- Report defect with viewport, element, expected vs actual.

## Step 7 — Authorized Code Change + Retest

- Only modify code in authorized project.
- Apply fix.
- Reload/re-navigate.
- Capture after screenshot at affected viewports.

## Step 8 — Report

- Before/after screenshots (`docs/design/screenshots/<project>/` or task dir).
- Structured report: viewports, overflow status, console errors, defects found/fixed, before/after evidence.

## Tool Fallbacks

1. BrowserSkill (`bsk`) — logged-in browser (needs user extension).
2. Playwright MCP (`npx -y @playwright/mcp@0.0.38`) — headed via local launch.
3. Local Playwright (`npx playwright`) — headless/scripted.
4. computer-use MCP — visible desktop browser (fallback for visible operation).

## Safety

- User-authorized project only; never run against protected repos.
- No deployment.
- No secrets.
- Explicit approval before any code change; user may narrow scope.
