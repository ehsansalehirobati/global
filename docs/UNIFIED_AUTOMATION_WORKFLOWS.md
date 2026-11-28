# Unified Automation Workflows — Phase 11

## Overview

Three integrated automation capabilities:
1. **cPanel Complete Administration** — shared hosting control via UAPI
2. **Browser Complete Control** — web automation via Playwright/CDP
3. **Windows Complete Computer Control** — desktop automation via computer-use MCP

## Workflow 1: Deploy + Verify + Visual Check (cPanel → Browser → Windows)

```
1. [Windows] Launch cPanel Terminal / WebSSH via computer-use MCP
   - Activate window, type commands to check UAPI availability
2. [cPanel] Deploy application via Git Version Control (UAPI)
   - `VersionControl::deploy_repo` → returns deployment status
3. [Browser] Launch browser via Playwright, navigate to deployed site
   - `page.goto('https://site.com')`, wait networkidle
4. [Browser] Capture screenshot + performance metrics
   - `page.screenshot({ fullPage: true })`, `page.performance.metrics()`
5. [Windows] Open screenshot in default viewer, verify visually
   - `computer-use_launch_app` → screenshot viewer
   - `computer-use_screenshot` → final desktop state
```

## Workflow 2: Backup + Download + Save (cPanel → Browser → Windows)

```
1. [cPanel] Trigger backup generation via UAPI `Backup::generate_full_backup`
2. [Browser] Navigate to cPanel backup download page
   - `page.goto('https://cpanel.example.com/backup')`
3. [Browser] Click download button, wait for download event
   - `page.waitForDownload()`, `download.saveAs(path)`
4. [Windows] Verify downloaded file via PowerShell
   - `Get-ChildItem`, `Get-FileHash`
5. [Windows] Move to backup archive directory via `Move-Item`
```

## Workflow 3: Diagnose + Screenshot + Report (Windows + cPanel + Browser)

```
1. [Windows] Screenshot current desktop state (computer-use_get_desktop_state)
2. [cPanel] Check error logs via UAPI `ErrorLog::get_error_log`
3. [Browser] Navigate to website, capture console errors
   - `page.waitForEvent('console')`, collect messages
4. [Browser] Capture screenshot of error page
5. [Windows] Save diagnostic report to desktop via PowerShell `Out-File`
```

## Workflow 4: Form Fill + Submit + Confirm (Browser → cPanel → Windows)

```
1. [Browser] Navigate to cPanel login, fill credentials (with approval)
2. [Browser] Submit login form
3. [Browser] Navigate to target feature (e.g., email accounts)
4. [Browser] Fill form, submit, wait for success notification
5. [Windows] Screenshot result via computer-use
```

## Integration Points

| Integration | Method | Status |
|-------------|--------|--------|
| computer-use MCP → Kilo | Direct MCP connection | OPERATIONALLY VERIFIED |
| Playwright → Kilo | Local `npx playwright` CLI | OPERATIONALLY VERIFIED |
| cPanel UAPI → Kilo | Documented UAPI endpoints + HTTP | CONFIGURED (no live credentials) |
| PowerShell → Kilo | Native Windows shell | OPERATIONALLY VERIFIED |
| GitHub → Kilo | `gh` CLI available | OPERATIONALLY VERIFIED |

## Safety Gates

- All mutation workflows require explicit user approval at each step.
- Credentials never logged or persisted.
- Read-only diagnostics allowed by default.
- Production changes require explicit approval per operation.