---
name: cpanel-cron-automation
description: cPanel Cron automation — Cron Jobs management, schedule configuration (minute/hour/day/month/weekday), command execution, environment variables, output/logging, email notifications, security, time zones, cron editing, cron removal.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Cron Automation

## Purpose

Schedule and manage Cron jobs through cPanel Cron Jobs.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List cron jobs | UAPI `Cron::listjobs` / UI | STRUCTURAL |
| Add cron job | UAPI `Cron::addjob` / UI | STRUCTURAL |
| Remove cron job | UAPI `Cron::removejob` / UI | STRUCTURAL |
| Edit cron schedule | UAPI / UI | STRUCTURAL |
| Environment variables | UAPI / UI | STRUCTURAL |
| Email notifications | UAPI / UI | STRUCTURAL |
| Time zone | UAPI / UI | STRUCTURAL |
| Log inspection | Shell / UI | STRUCTURAL |
| Security | UI settings | STRUCTURAL |

## UAPI Endpoints

- `Cron::listjobs` — list jobs
- `Cron::addjob` — add job
- `Cron::removejob` — remove job

## Safety

- Cron job creation requires approval.
- Destructive cron jobs (e.g., deletion scripts) require explicit approval.

## Diagnostics

- Verify command syntax via dry-run (`php script.php --help`, `./script.sh --help`).
- Test command via Terminal before scheduling.
- Check cron execution logs via `/var/log/cron` or app logs.