# Node Passenger Deployment Adapter

- **Host**: Shared hosting / VPS / cloud with Passenger (Phusion Passenger)
- **Source**: Node.js app via Passenger
- **Status**: REQUIRED_FOR_NODE_SHARED_HOSTING

## Capabilities
- Passenger runtime (Passenger Enterprise/Community).
- App deploy via passenger_wsgi / Passenger config.

## Inputs
- App root, entry point, Node version.

## Outputs
- Running Node app.

## Validation
- Config syntax check; app start test.

## Failure Modes & Recovery
- Passenger not installed → fallback Node via fpm wrapper or VPS/container.
- App crash → logs inspect.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- Passenger unavailable on provider.
