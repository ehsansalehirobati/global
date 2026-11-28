---
name: browser-account-profiles
description: Browser account profile isolation — separate isolated profiles per account/project, maintain persistent login state per profile, session status per profile, avoid cross-contamination, profile cleanup on close.
metadata:
  type: skill
  domain: browser
  status: IN_PROGRESS
---

# Browser Account Profiles

## Purpose

Isolate authenticated sessions per account/project using separate Chromium profiles.

## Profile Rules

1. Each project/account gets its own Chrome/Edge profile directory (unique path, no shared cookies).
2. Never share profile between projects — cross-contamination risk.
3. Profile persistence: keep profile between task runs if user requests; otherwise, create fresh.
4. Profile switching: use `bsk tab borrow <tab-id>` or `bsk session start --profile <id>` if supported.
5. Profile cleanup: on close, retain user data only if explicitly requested; otherwise, let the profile directory persist (user-managed).

## Isolation Practices

- Never merge credentials/session state from different profiles.
- Profile paths are project-relative, never shared across unrelated tasks.
- When a profile is no longer needed, inform user of its location; user decides whether to keep/delete.

## Output

- Profile path per account/project.
- Session status per profile (authenticated / unauthenticated / unknown).
- Instructions for manual profile management if needed.

## Safety

- Never extract or export passwords/tokens from profiles.
- Profile paths never included in logs or documentation that leave the machine.