---
name: directadmin-deployment-engineering
description: Reusable DirectAdmin deployment engineering — file manager/SFTP, API, .htaccess, document root isolation, cron, database, PHP selector.
---

# DirectAdmin Deployment Engineering

**Scope**: Shared hosting DirectAdmin deployment.

## Capabilities
- File Manager + SFTP/FTP uploads.
- DirectAdmin API deploy (provider-dependent).
- `.htaccess` config.
- Document root isolation (`domains/domain/public_html`).
- Cron jobs.
- Database config.
- PHP selector version.

## Deployment Process
1. Build artifacts locally/CI.
2. SFTP upload to public_html.
3. Configure `.htaccess`.
4. Import database schema if needed.
5. Health check.
6. Rollback via previous snapshot/restore.

## Security
- Prefer SFTP over FTP.
- Credentials in secrets store only.

## Failure Recovery
- API unavailable → SFTP/FTPS manual deploy.
- Rollback → previous file snapshot restore.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`

## Operational Limits
- DirectAdmin APIs vary; provider-specific docs required.