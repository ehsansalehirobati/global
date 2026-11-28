---
description: Manage browser account profiles — isolated profile per account/project, persistent login state, session status, no cross-contamination, cleanup on close
agent: code
model: anthropic/claude-opus-5
---

Browser Account Profiles

## Procedure

1. **Assign profile** per account/project (unique directory, no shared cookies).
2. **Start session** with profile.
3. **Persist** login state between runs if user requests; otherwise fresh.
4. **Check status** per profile (authenticated / unauthenticated / unknown).
5. **Logout** (user approval) or leave profile directory in place (user-managed).

## Isolation Rules

- Never share profile between projects.
- Never merge credentials/session state across profiles.
- Profile paths are project-relative; never logged outside machine.

## Output

- Profile path per account/project, session status, manual management notes.

## Safety

- Never extract/export passwords/tokens from profiles.