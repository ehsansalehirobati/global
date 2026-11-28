---
name: cpanel-ftp-sftp-management
description: cPanel FTP/FTPS/SFTP account management — FTP accounts, FTPS, SFTP, chrooted vs shared access, bandwidth/quota enforcement, home directory mapping, login credentials handling, connection troubleshooting.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel FTP/SFTP Management

## Purpose

Manage FTP/FTPS/SFTP accounts and diagnose access.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List FTP accounts | UI / UAPI `FTP::listusers` | STRUCTURAL |
| Add FTP account | UAPI `FTP::adduser` / UI | STRUCTURAL |
| Delete FTP account | UAPI `FTP::deluser` / UI | STRUCTURAL |
| List SFTP users | UI / config | STRUCTURAL |
| Connection diagnostics | FTP/SFTP client tests | STRUCTURAL |

## UAPI Endpoints

- `FTP::listusers` — list FTP users
- `FTP::adduser` — add FTP user
- `FTP::deluser` — delete FTP user

## Safety

- Credentials must never be logged.
- Mutations require approval.

## Diagnostics

- Test connection via local FTP client / scripted passive mode handshake.
- Validate hostname/ports (21, 22, 990).
- Check passive mode settings for NAT/firewall.