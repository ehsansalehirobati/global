---
name: authenticated-browser-automation
description: Safe authenticated browser automation — navigate to site, detect auth state, open official login page, pause for user-assisted credentials (Google OAuth / MFA / CAPTCHA via user interaction), verify successful auth, reuse session where permitted, isolated profiles, session status/logout controls. Never collect raw passwords via chat or plain-text storage; never bypass MFA/CAPTCHA/security.
metadata:
  type: skill
  domain: browser
  status: IN_PROGRESS
---

# Authenticated Browser Automation

## Purpose

Safely drive an authenticated browser flow: navigate → detect auth → login (user-assisted) → verify → reuse session.

## Required Behavior

1. **Navigate** to requested website.
2. **Detect auth state**:
   - Logged in: show user/session info via DOM/identity.
   - Logged out: proceed to official login page (direct navigation, no credential capture by agent).
3. **If not authenticated**:
   - Open official login page via navigation only.
   - **Pause** for user to enter credentials directly in browser (human interaction).
   - Support Google OAuth / MFA / CAPTCHA through user interaction (agent observes, never automates human action that bypasses controls).
4. **Verify successful authentication**:
   - Post-login navigation/state check.
   - Confirm session established (auth token/cookie set, user session).
5. **Reuse session**:
   - Where permitted: reuse authenticated context for subsequent tasks.
   - Where not permitted: new isolated context.
6. **Session controls**:
   - Status query.
   - Logout control (explicit user approval).

## Hard Security Rules

- **Never** collect raw passwords through chat, Kilo prompts, logs, plain-text files, Git repos, or documentation.
- **Never** extract browser passwords or export session secrets to model context.
- **Never** bypass MFA, CAPTCHA, website security controls, or access restrictions.
- **Never** persist credentials from agent side (no agent-side credential storage).
- Explicit approval required for: payments, purchases, publishing, sending messages, deleting data, changing DNS, changing security settings, or other sensitive actions.

## Tooling

1. BrowserSkill (`bsk`) — via user-authenticated browser.
2. Playwright MCP — `browser_navigate`, `browser_login` (if provided) or manual.
3. computer-use MCP — for user-assisted native flows.

## Failure Handling

- On MFA/CAPTCHA: pause and hand control to user; do not auto-skip.
- On timeout: run `bsk sync`, inspect state, resume or restart cleanly.

## Output

- Session status report, verification evidence, logout procedure.
