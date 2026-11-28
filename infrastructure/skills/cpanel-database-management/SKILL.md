---
name: cpanel-database-management
description: cPanel database management — MySQL Wizard, MySQL databases, MySQL users, privileges, phpMyAdmin, export/import, backup/restore, connection diagnostics, remote access.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Database Management

## Purpose

Manage MySQL/MariaDB databases, users, privileges, and backups through cPanel.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List databases | UAPI `Mysql::ListDatabases` | STRUCTURAL |
| Create database | UAPI `Mysql::CreateDatabase` | STRUCTURAL |
| Create user + grant | UAPI `Mysql::CreateUser` | STRUCTURAL |
| Grant privileges | UAPI `Mysql::GrantPrivileges` | STRUCTURAL |
| Revoke privileges | UAPI `Mysql::RevokePrivileges` | STRUCTURAL |
| phpMyAdmin access | UI / config | STRUCTURAL |
| Database export/import | MySQL dump / phpMyAdmin | STRUCTURAL |
| Database backup/restore | cPanel backups, mysqldump | STRUCTURAL |
| Remote access | MySQL settings | STRUCTURAL |
| Connection diagnostics | MySQL client tests | STRUCTURAL |

## UAPI Endpoints

- `Mysql::ListDatabases` — list databases
- `Mysql::CreateDatabase` — create DB
- `Mysql::CreateUser` — create user
- `Mysql::GrantPrivileges` — grant
- `Mysql::RevokePrivileges` — revoke

## Safety

- All mutations require approval.
- Never grant ALL PRIVILEGES unnecessarily; use least privilege.

## Diagnostics

- Test host/port/socket connectivity.
- Validate charset/collation (utf8mb4).
- Check resource limits (max_connections, max_user_connections).