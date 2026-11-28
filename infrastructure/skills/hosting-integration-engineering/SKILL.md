---
name: hosting-integration-engineering
description: Reusable hosting integration engineering — web server adapters (Apache/Nginx/Passenger/nginx, LiteSpeed), reverse proxy, PHP-FPM config, headers, cron, SSL, storage, health checks.
---

# Hosting Integration Engineering

**Scope**: Universal — hosting-level integration.

## Adapters
- Apache + mod_php + Passenger / mod_proxy.
- Nginx + Passenger / nginx + php-fpm.
- LiteSpeed LSAPI.
- Static hosting (nginx/Apache static).

## Integration Tasks
- Document root configuration.
- PHP-FPM pool sizing.
- Apache modules (mod_rewrite, mod_headers, mod_env).
- Nginx vhost/site config.
- Headers (CSP, HSTS, security).
- TLS/SSL cert path.
- Cron (system/scheduler).
- Health endpoint routing.
- Static asset handling (SPA fallback, cache headers).

## Validation
- Simulated web server config checks where possible; manual review otherwise.

## Failure Recovery
- Web server misconfig → rollback via config backup.
- If runtime cannot be validated → BLOCKED for that item.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\deployment-rollback-and-recovery\SKILL.md`

## Operational Limits
- Actual runtime validation requires hosting access; otherwise config review only.