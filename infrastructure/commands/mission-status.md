---
description: Report current autonomous mission status, phase, blockers, and next steps
agent: code
model: anthropic/claude-opus-5
---

Read `MISSION_STATE.json` and `TASK_QUEUE.md` from `%USERPROFILE%\KiloResources\AutonomousMission\` and report the current phase, step statuses, blockers, and next recommended actions. Do not modify state files unless the user explicitly asks.
