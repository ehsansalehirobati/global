---
name: deployment-rollback-and-recovery
description: Reusable deployment rollback and incident recovery for shared hosting — artifact rollback, database rollback, file snapshot restore, traffic switch, health verification, runbook.
---

# Deployment Rollback and Recovery

**Scope**: Universal.

## Rollback Strategies
1. Artifact/asset rollback (new release swap / symlink / restore).
2. Database rollback (backup restore / migration reversal).
3. File rollback (previous snapshot restore / FTP/SFTP).

## Runbook Steps
1. Assess incident severity.
2. Initiate traffic switch (maintenance mode via web server if needed).
3. Execute rollback strategy with evidence capture.
4. Run health check (`/up`, key routes, DB connectivity).
5. Log and monitor.

## Constraints
- Backup before any destructive action.
- Migrations must be reversible or backup-before-migrate.
- Never delete user data during rollback.

## Validation
- Dry-run rollback drill on disposable environment.

## Failure Recovery
- If rollback fails → escalate via infrastructure; restore from off-site backup.
- If backup unavailable → escalate; never fabricate backup.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\website-monitoring-backup-recovery\SKILL.md`

## Operational Limits
- Backups must be off-site for recovery guarantee.