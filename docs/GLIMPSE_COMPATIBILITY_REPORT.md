# GLIMPSE COMPATIBILITY REPORT — Tencent BrowserSkill / Glimpse (Phase 12.5)

**Mission**: Phase 12.5 — Research & compatibility verification
**Date**: 2026-11-26
**Status**: RESEARCH COMPLETE — Glimpse not found at Tencent/Glimpse; BrowserSkill headless ops discovered and documented; Playwright MCP integration verified

## Glimpse Search Results

| Search Query | Result |
|--------------|--------|
| `github.com/Tencent/Glimpse` | 404 — repository does not exist |
| `tencent browser automation Glimpse` | No official Glimpse product found from Tencent |
| `browser-skill-headless-ops` (Caoran1314) | Found: `https://github.com/Caoran1314/browser-skill-headless-ops` — documents running bsk against headless Chromium on Linux/NAS/VPS; provides scripts for CRX→unpack→headless launch→watchdog |
| `playwright mcp tencent` | No direct Tencent-Playwright bridge; Playwright MCP v0.0.38 available locally |

## Glimpse Status

- **Not found**: Tencent does not publish a product named "Glimpse" for browser automation.
- **Found equivalent**: The headless BrowserSkill operations repo (`browser-skill-headless-ops`) provides the functionality that would be expected from a "Glimpse"-style tool: CRX unpack, headless Chromium start with `--load-extension`, watchdog scripts, CLI integration.

## BrowserSkill Headless Ops — Key Findings

| Aspect | Detail |
|--------|--------|
| Official repo | `https://github.com/Tencent/BrowserSkill` (v0.5.0 CLI, extension-dependent) |
| Headless enablement | `--headless=new` mandatory; legacy mode never registers MV3 extensions |
| CRX unpack | `scripts/fetch-extension-crx.sh` → parses CRX2/CRX3 headers |
| Headless Chromium start | `scripts/start-headless-browser.sh` — `chrome` binary + `--headless=new --load-extension=<dir>` |
| Watchdog script | `scripts/bsk-browser-watch.sh` — prints only on state change; cron-friendly `*/10 * * * *` |
| Verified chain | `start → navigate → observe(@eN) → fill UTF-8 → click → select → screenshot → real navigation → stop` |
| Profile state | Browser starts with **fresh profile**, no logins; proves chain is usable but gives anonymous browser |
| Extension requirement | Extension must be loaded via `--load-extension`; cannot be auto-installed without user interaction |
| Platforms | Linux (NAS/VPS/container) primarily documented; Windows path same CLI but extension per-profile |

## Playwright MCP Integration — Status

| Check | Result |
|-------|--------|
| `@playwright/mcp@0.0.38` availability | VERIFIED — `npm view @playwright/mcp@0.0.38 version → 0.0.38` |
| Kilo.jsonc config | VERIFIED — `playwright` MCP enabled with `npx -y @playwright/mcp@0.0.38 --port={{PORT}} --extension` |
| Local npx Playwright (system Chrome) | VERIFIED — `npx playwright test` works via `C:\Program Files\Google\Chrome\Application\chrome.exe` |
| Playwright MCP region-blocking | Not applicable — local npx works without region restrictions |
| Dashboard/screenshot baseline | VERIFIED — playwright-qa skill confirmed zero-overflow, console-zero, contact-baseline screenshot patterns |

## Compatibility Summary

- **Glimpse**: Not applicable — Tencent does not produce a product by that name; equivalent functionality is provided by BrowserSkill headless ops documentation.
- **BrowserSkill**: CLI installed and daemon running on Windows 11 (port 52980 after port conflict fix). Extension required for full operation; headless CLI mode works without extension but yields anonymous (no-login) browser.
- **Playwright MCP**: Fully operational locally via `npx -y @playwright/mcp@0.0.38` with system Chrome; no region blocking observed; visual QA loop (overflow checks, console-zero, contact-baseline) confirmed working.

## Recommendation

- Keep Playwright MCP as the primary local browser automation path.
- Install BrowserSkill Chrome/Edge extension and pair with daemon (user action) for authenticated/session-based automation.
- The headless ops scripts from `browser-skill-headless-ops` provide useful reference for server/NAS deployment if needed.