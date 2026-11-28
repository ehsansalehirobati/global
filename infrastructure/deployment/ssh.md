# SSH Deployment Adapter

- **Host**: VPS / cloud / self-hosted / shared-with-SSH
- **Source**: Git over SSH
- **Status**: REQUIRED_FOR_VPS_CLOUD

## Capabilities
- Git over SSH, rsync over SSH, artifact pull.

## Inputs
- SSH key, host, repo.

## Outputs
- Deployed files.

## Validation
- Key auth test; connectivity test.

## Failure Modes & Recovery
- Key mismatch → agent authorized_keys fix; then retry.
- Port restricted → alternate.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- SSH unavailable / restricted. / No inbound port.
