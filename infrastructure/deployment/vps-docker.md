# VPS / Docker Deployment Adapter

- **Host**: VPS / cloud / self-hosted
- **Source**: Docker compose / systemd / Ansible / bare metal
- **Status**: REQUIRED_FOR_VPS_CLOUD

## Capabilities
- Docker compose orchestration.
- systemd units.
- Ansible playbooks.

## Inputs
- Compose file, env, secrets.

## Outputs
- Running stack (web, app, db, redis, cron).

## Validation
- Compose config validation; health endpoints.

## Failure Modes & Recovery
- Container crash → logs + restart policy.
- DB migration → backup before migrate.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- VPS resources insufficient.
