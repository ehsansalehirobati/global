---
name: hosting-capability-detection
description: Reusable hosting capability detection — discover host type, PHP/Node versions, DB engines, Redis/Docker/SSH availability, cron, process limits, and select compatible architecture.
---

# Hosting Capability Detection

**Scope**: Universal — probe hosting environment before architecture selection.

## Detection Axes
- Host type: cPanel/DirectAdmin/PHP shared/Node shared/Managed WP/VPS/cloud.
- PHP version & engine (mod_php/FPM/Passenger).
- Node version (if Node shared).
- Database engines/versions.
- Redis availability.
- Docker availability.
- SSH access (full/none/limited).
- SFTP/FTPS/FTP support.
- Cron availability.
- Storage/process limits.
- API availability (cPanel UAPI/DirectAdmin API).

## Procedure
1. Read hosting docs/config.
2. Record capability matrix entry per host.
3. Compare against chosen framework requirements.
4. Select compatible architecture or flag gap.

## Failure Recovery
- Missing required capability → fallback to VPS/Node path or document as BLOCKED.
- Never fabricate capabilities.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-architecture\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\hosting-integration-engineering\SKILL.md`

## Machine-Readable Output
- `docs/hosting-capabilities.json`.