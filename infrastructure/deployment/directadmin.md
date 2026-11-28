# DirectAdmin Deployment Adapter

- **Host**: Shared hosting on DirectAdmin
- **Source**: DirectAdmin file manager/SFTP/API
- **Status**: REQUIRED_FOR_DIRECTADMIN_HOSTING

## Capabilities
- File Manager + SFTP/FTPS.
- DirectAdmin API deploy (provider-dependent).
- PHP selector version.

## Inputs
- Document root (`domains/<domain>/public_html`).
- Artifacts.

## Outputs
- Deployed files.

## Validation
- API availability check.

## Failure Modes & Recovery
- API unavailable → SFTP/FTPS manual deploy.
- Rollback → previous snapshot restore.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- Provider lacks API. / FTP only permitted without TLS → use FTPS.
