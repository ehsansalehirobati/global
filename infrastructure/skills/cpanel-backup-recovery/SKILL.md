---
name: cpanel-backup-recovery
description: cPanel backup and recovery — full/partial backups via Backup Wizard, home directory, databases, email, restore validation, disaster recovery, recovery testing, restore scheduling, cpmove format, incremental backups.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Backup & Recovery

## Purpose

Manage and execute backups and disaster recovery through cPanel.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List backups | UAPI `Backup::listbackups` / UI | STRUCTURAL |
| Generate full backup | UAPI `Backup::generate_full_backup` / UI | STRUCTURAL |
| Generate partial backup | UAPI `Backup::generate_partial_backup` / UI | STRUCTURAL |
| Restore full backup | UAPI `Backup::restore_full_backup` / UI | STRUCTURAL |
| Restore partial backup | UAPI `Backup::restore_partial_backup` / UI | STRUCTURAL |
| Schedule backups | UI / UAPI `Backup::schedule_backup` | STRUCTURAL |
| cpmove format | UI | STRUCTURAL |
| Backup size estimation | UI / disk usage | STRUCTURAL |
| Resource usage during backup | UAPI | STRUCTURAL |

## UAPI Endpoints

- `Backup::listbackups` — list backups
- `Backup::generate_full_backup` — full backup
- `Backup::generate_partial_backup` — partial backup
- `Backup::restore_full_backup` — restore full
- `Backup::restore_partial_backup` — restore partial
- `Backup::schedule_backup` — schedule

## Safety

- Restore operations are destructive to existing data; requires approval.
- Full backup generation requires disk space; verify availability.