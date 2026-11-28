# cPanel UAPI Deployment Adapter

- **Host**: Shared hosting on cPanel (cPanel/WHM)
- **Source**: cPanel API (UAPI / WHM API)
- **Status**: REQUIRED_FOR_SHARED_HOSTING

## Capabilities
- UAPI endpoints: `Git::SyncRepo`, `FileManager`, `Cron`, `PHPConfig`, `Email`, `Databases`.

## Inputs
- API token / OAuth scope.
- Repo URL, branch, document root.

## Outputs
- Deployed files via API.

## Validation
- Token scope check.
- UAPI version compatibility.

## Failure Modes & Recovery
- OAuth token unavailable → manual cPanel UI deploy or SFTP.
- Rate limits → backoff.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- OAuth credential not connected / scoped insufficiently.
