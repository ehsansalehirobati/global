---
name: github-actions-deployment
description: Reusable GitHub Actions deployment engineering — workflows for build, test, artifact, dry-run/staging, and deploy via cPanel UAPI / SFTP / FTPS with secrets, exclusions, and remote health checks.
---

# GitHub Actions Deployment Engineering

**Scope**: CI/CD deployment for shared hosting.

## Workflow Stages
1. Build.
2. Automated tests.
3. Static analysis.
4. Staging deploy (disposable) — allowed autonomously.
5. Production deploy — explicit approval required.
6. Remote health check — required before marking success.

## Artifact Exclusions
- `.env`, `.env.production`
- `.git`
- Dev dependencies (`node_modules`, `vendor/dev`)
- logs, backups, temp

## Transport Security
- Prefer SFTP/FTPS over FTP.
- Secrets in GitHub Actions Secrets only — never in repo.
- Exclude secret-bearing files under public_html.

## Requirements
- Build artifacts before transfer.
- Dry-run/staging support.
- Prevent accidental remote deletion.
- Preserve uploads/user data.

## Failure Recovery
- Deploy failure → rollback via previous artifact/symlink.
- Health check fail → halt, alert.

## Approval Gates
- Production deployment requires explicit approval.
- Never deploy production autonomously without approval.

## References
- `C:\Users\lenovop50\.config\kilo\skills\deployment-rollback-and-recovery\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`

## Operational Limits
- No production deploy without human approval.