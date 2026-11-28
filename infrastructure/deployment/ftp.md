# Plain FTP Deployment Adapter

- **Host**: Shared hosting / VPS / cloud
- **Source**: Plain FTP file transfer (insecure)
- **Status**: NOT_REQUIRED — legacy fallback only

## Capabilities
- Plain FTP transfer of artifacts.

## Inputs
- Host, user, port, root path, artifact dir.

## Outputs
- Deployed files.

## Security Note
- Plain FTP transmits credentials/in-transit data unencrypted → use only when no FTPS/SFTP available; prefer FTPS adapter.

## Failure Modes & Recovery
- Fallback path only.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- Disallowed by policy; use SFTP/FTPS instead.
