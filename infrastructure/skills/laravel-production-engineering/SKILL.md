---
name: laravel-production-engineering
description: Reusable Laravel production engineering for shared hosting — composer production deps, build assets outside prod, public root isolation, storage permissions, migrations, cache, backup, health checks, rollback.
---

# Laravel Production Engineering

**Scope**: Laravel on shared hosting (primary) and VPS/cloud (fallback).

## Shared-Hosting Laravel Production Requirements
1. **Build assets outside production**: run Vite/Tailwind build in CI; serve `public/build`.
2. **Composer**: production-only deps (`composer install --no-dev --optimize-autoloader --no-scripts`).
3. **Environment**: `.env.production` non-public; never commit; storage outside public.
4. **Public root isolation**: source, composer files, private storage NOT under public root.
5. **Storage**: `storage/` writable by web server user; `storage/framework/cache` file driver.
6. **Migrations**: ordered, reviewed, reversible where supported; never auto-run on deploy without approval.
7. **Cache**: file cache driver for shared (no Redis).
8. **Scheduler**: cron entry for `schedule:run` (shared cron).
9. **Backup**: Laravel Backup service or script; off-site.
10. **Health check**: `/up` route returning 200; supervisor ping.

## Security
- HTTPS only; enforce in web server.
- HSTS, CSP via header (hosting-adapter).
- Rate limit, audit logging.
- No debug on prod; `APP_DEBUG=false`.

## Validation
- `composer validate`, `composer install --no-dev`.
- PHPUnit/Pest tests.
- Laravel routes with auth middleware.
- File permissions: storage 775/2775, public 755.

## Failure Recovery
- Migrate rollback: backup DB before migrations; use `--pretend` in staging.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\filament-custom-admin\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\livewire-engineering\SKILL.md`