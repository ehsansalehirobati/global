---
description: Safe authenticated browser automation — navigate, detect auth, open official login, pause for user credentials (OAuth/MFA/CAPTCHA), verify, reuse session, logout control
agent: code
model: anthropic/claude-opus-5
---

Authenticated Browser Automation Workflow

## Input

- Target website URL
- Optional: project profile (default: dedicated per task)

## Procedure

1. **Navigate** to requested website via BrowserSkill (`bsk open <url>`) or Playwright MCP.
2. **Detect auth state** via DOM/session:
   - Logged in → show session info (no secrets).
   - Not authenticated → go to step 3.
3. **Open official login page** (navigation only).
4. **Pause** — user enters credentials directly in browser. Do not type passwords.
5. **Observe** OAuth redirect / MFA challenge / CAPTCHA as user interacts; never bypass.
6. **Verify** successful auth: post-login URL/state check.
7. **Reuse** session where permitted (same context/profile).
8. **Provide** logout control via user approval.

## Hard Rules

- Never collect raw passwords via chat, logs, or files.
- Never bypass MFA/CAPTCHA/security controls.
- Never persist agent-side credentials.
- Explicit approval for sensitive actions (payments, publishing, sending messages, deleting data, DNS, security settings).

## Tooling

- BrowserSkill (`bsk`) if extension paired.
- Playwright MCP for navigation/observe.
- computer-use MCP for visible browser flows.

## Output

- Session status report, verification evidence, logout procedure.