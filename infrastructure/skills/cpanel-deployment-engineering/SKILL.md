---
name: cpanel-deployment-engineering
description: Reusable cPanel deployment engineering — Git Version Control push/pull deploy, UAPI, .cpanel.yml, document root isolation, PHP config, cron, database config, rollback.
---

# cPanel Deployment Engineering

**Scope**: Shared hosting cPanel deployment.

## Capabilities
- Git Version Control (repository creation, remote config).
- `.cpanel.yml` deployment config.
- UAPI/Cpanel API deploy.
- Public document root isolation.
- PHP version config.
- Cron jobs.
- Database configuration.

## Verification Prerequisites
- Git deploy capability must be confirmed on target host.
- Document root path must match project.
- PHP version must satisfy framework requirements.

## Deployment Process
1. Build artifacts locally/CI.
2. Push to remote repo or deploy via UAPI.
3. Exclude `.env`, dev deps, logs, backups from transfer.
4. Apply `.cpanel.yml` post-deploy.
5. Health check `/up`.
6. Rollback via previous release symlink or restore.

## Security
- Credentials never in repo (GitHub Secrets).
- `.htaccess` CSP, HSTS, referrer policy.

## Failure Recovery
- Git not available → SFTP/FTP adapter.
- Rollback → previous release symlink swap.
- If UAPI OAuth unavailable → provider-neutral manual deploy.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\laravel-production-engineering\SKILL.md`

## Operational Limits
- cPanel capabilities vary by provider; verify before selecting.