---
description: Manage browser sessions — start/sync/close scoped sessions, borrow/return tabs, detach debug session, status checks, no shared daemon restart
agent: code
model: anthropic/claude-opus-5
---

Browser Session Management

## Procedure

1. **Start/reuse session**: `bsk open <url>` (prints VOM snapshot with `ctx=cN`).
2. **Sync after nav/human input**: `bsk sync`.
3. **Borrow/return user tabs**: `bsk tab borrow <tab-id>` / `bsk tab return <tab-id>`; never alter Automation settings to bypass confirmation.
4. **Dialog handling**: `bsk dialog` for native dialogs; `bsk operation` for suspended ops.
5. **Close**: `bsk close` when done — always, even on error.
6. **Status**: `bsk status`, `bsk browsers`.

## Rules

- On timeout / `dialog_pending` / `effect_state: "unknown"` → `bsk sync`, inspect, handle dialog; never blindly repeat a write.
- Never delete `~/.bsk/daemon.lock`.
- Never restart a shared daemon as a fix (`lock is already held` = correctly running).
- Return borrowed tabs; detach debugger on close.

## Output

- Session lifecycle report.