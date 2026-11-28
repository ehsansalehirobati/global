# FTPS Deployment Adapter

- **Host**: Shared hosting / VPS / cloud
- **Source**: FTPS (FTP over TLS) file transfer
- **Status**: REQUIRED_FOR_SHARED_HOSTING

## Capabilities
- FTPS transfer of artifacts (TLS-secured).

## Inputs
- Host, user, TLS, port, root path, artifact dir.

## Outputs
- Deployed files.

## Validation
- Connectivity/TLS test.

## Failure Modes & Recovery
- Port 21 plain FTP → use FTPS 990/TLS.
- Path perms.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- Provider disallows FTPS (rare). / Prefer SFTP.
