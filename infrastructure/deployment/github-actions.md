# GitHub Actions Deployment Adapter

- **Host**: Any target with deploy target (cPanel, VPS, cloud, static)
- **Source**: GitHub Actions workflow
- **Status**: REQUIRED_FOR_CI_CD_DEPLOYMENT

## Workflow Stages
1. Build.
2. Test.
3. Static analysis.
4. Staging deploy (disposable) — autonomous.
5. Production deploy — explicit approval required.
6. Remote health check — required before success.

## Artifact Exclusions
- `.env`, `.env.*`, `.git`, dev deps, logs, backups.

## Inputs
- Secrets: DEPLOY_HOST, DEPLOY_USER, DEPLOY_PASS/KEY, DEPLOY_PATH.

## Outputs
- Deployed files.

## Validation
- Dry-run / staging mode.
- Approval gate.

## Failure Modes & Recovery
- Deploy fail → rollback via previous artifact/symlink.
- Health check fail → halt, alert.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- No secrets configured / no approval runner configured.
