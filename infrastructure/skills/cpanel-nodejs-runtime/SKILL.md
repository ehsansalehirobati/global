---
name: cpanel-nodejs-runtime
description: cPanel Node.js runtime management — Node.js App Manager, application registration, startup command, environment variables, dependency installation, npm, port management, application status, logs, restart, application removal.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Node.js Runtime

## Purpose

Manage Node.js applications through cPanel's Node.js App Manager.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List Node.js apps | UAPI `NodeJS::listapps` / UI | STRUCTURAL |
| Create app | UAPI `NodeJS::create_app` / UI | STRUCTURAL |
| Register app | UAPI `NodeJS::addapp` / UI | STRUCTURAL |
| Delete app | UAPI `NodeJS::deleteapp` / UI | STRUCTURAL |
| Restart app | UAPI `NodeJS::restartapp` / UI | STRUCTURAL |
| Update app | UAPI `NodeJS::updateapp` / UI | STRUCTURAL |
| Install dependencies | Shell `npm install` via Terminal | STRUCTURAL |
| Env variables | UAPI `NodeJS::setenv` / UI | STRUCTURAL |
| Port management | UAPI / UI | STRUCTURAL |
| App status | UAPI / UI | STRUCTURAL |
| Logs | UI / `~/.nodejs/.../log` | STRUCTURAL |

## UAPI Endpoints

- `NodeJS::listapps` — list apps
- `NodeJS::create_app` — create app
- `NodeJS::deleteapp` — delete app
- `NodeJS::restartapp` — restart
- `NodeJS::updateapp` — update
- `NodeJS::setenv` — environment variables

## Safety

- App creation/deletion requires approval.
- Runtime changes require approval.

## Diagnostics

- `node -v`, `npm -v` via Terminal.
- Check app status via UAPI/UI.
- Logs via app-managed log files.