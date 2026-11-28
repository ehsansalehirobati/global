---
name: browser-session-management
description: Browser session lifecycle management — start scoped sessions, sync snapshots, close sessions, borrow/return user tabs, detach debug session, status checks, restart policy (never restart shared daemon).
metadata:
  type: skill
  domain: browser
  status: IN_PROGRESS
---

# Browser Session Management

## Purpose

Manage browser sessions safely: lifecycle, state sync, tab boundaries, cleanup.

## Session Rules

1. `bsk open <url>` starts/reuses scoped session, prints VOM snapshot with `[state ... ctx=cN]`.
2. `bsk sync` after navigation or human input.
3. `bsk close` when done — always close even on error unless user asked to keep open.
4. Borrow/return user tabs via `bsk tab borrow <tab-id>`; never alter Automation settings to bypass user confirmation.
5. Never delete `~/.bsk/daemon.lock`; never restart a shared daemon as a fix (`lock is already held` means correctly running).
6. On timeout / `dialog_pending` / `effect_state: "unknown"` → run `bsk sync`, inspect, handle dialog via `bsk dialog`, then retry — never blindly repeat a write action.

## Status

- `bsk status` — daemon version, protocol, pid, uptime, WS port, connected browsers, active sessions.
- `bsk browsers` — list connected browsers with instance IDs.

## Cleanup

- Always close sessions after task completion.
- Return borrowed tabs.
- Detach debugger on close.
