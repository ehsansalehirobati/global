---
name: ftp-ftps-sftp-deployment
description: Reusable FTP/FTPS/SFTP deployment engineering — encrypted transfer, artifact exclusions, secret protection, dry-run, dry-run/staging, remote health check, rollback.
---

# FTP/FTPS/SFTP Deployment Engineering

**Scope**: Universal FTP-family deployment.

## Transport Preference
1. SFTP (preferred — encrypted, key auth).
2. FTPS (acceptable — TLS).
3. FTP — only as last resort with documented risk.

## Requirements
- Build before transfer.
- Exclusions: `.env`, `.git`, dev deps, logs, backups.
- Secrets not in files.
- Dry-run/staging support.
- Preserve user data/uploads.
- Remote health check after deploy.
- Failure detection + rollback.

## Failure Recovery
- Rollback via previous snapshot/restore or symlink swap.

## References
- `C:\Users\lenovop50\.config\kilo\skills\github-actions-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\deployment-rollback-and-recovery\SKILL.md`

## Operational Limits
- No production deploy without explicit approval.