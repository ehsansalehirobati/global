# cPanel Git Deployment Adapter

- **Host**: Shared hosting on cPanel (cPanel/WHM)
- **Source**: Build artifacts or repo push via cPanel Git Version Control
- **Status**: REQUIRED_FOR_SHARED_HOSTING

## Capabilities
- Git Version Control (push-based) deployment.
- `.cpanel.yml` post-deploy hooks.
- UAPI `Git::SyncRepo` where provider supports.
- PHP version selection via cPanel.

## Inputs
- Remote repo, branch, document root.
- Built artifact directory.

## Outputs
- Deployed files under document root.
- Health check via `http(s)://domain/up`.

## Exclusions
- `.env`, `.env.*`, logs, backups, vendor/dev deps, node_modules, .git.

## Validation
- Staging dry-run → staging deploy → health check → production gate approval.

## Failure Modes & Recovery
- Git deploy unavailable → fallback SFTP adapter.
- Rollback → release symlink or restore snapshot.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- Provider lacks Git deploy capability.
