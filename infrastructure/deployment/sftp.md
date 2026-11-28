# SFTP Deployment Adapter

- **Host**: Shared hosting / VPS / cloud
- **Source**: SFTP (encrypted) file transfer
- **Status**: REQUIRED_FOR_SHARED_HOSTING

## Capabilities
- SFTP binary transfer of artifacts.

## Inputs
- Host, user, key/password, root path, artifact dir.

## Outputs
- Deployed files.

## Validation
- Connectivity/permission test.

## Failure Modes & Recovery
- Permissions → set correct dir perms; ownership web user.
- Restart needed → restart web app.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- SFTP blocked by firewall. / Pure FTP only (avoid; prefer FTPS).
