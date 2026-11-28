---
name: shared-hosting-architecture
description: Reusable shared hosting architecture research, capability matrix evaluation, and architecture fallback for professional websites and custom admin panels on cPanel/DirectAdmin/PHP/Node shared hosting, VPS, cloud, self-hosted.
---

# Shared Hosting Architecture

**Scope**: Universal — primary host mode is shared hosting.

## Purpose
Select and document an architecture that satisfies the hosting reality of shared hosting before any code is written.

## Capability Axes
For each candidate target host (cPanel shared, DirectAdmin shared, PHP shared, Node shared, Managed WP), verify:

| Axis | Required | Notes |
|-------|----------|-------|
| PHP version | Shared: 8.1–8.3 for common stacks | Laravel 13 expects PHP 8.2+ |
| MySQL/MariaDB | Shared: 5.7–10.11 | Per-provider |
| Redis | Shared: usually NOT available | Fallback to file/database cache |
| Docker | Usually NOT | Fallback to PHP-FPM + mod_php/cPanel |
| SSH | Shared: typically limited | SFTP preferred for deploy |
| Cron | Shared: standard cron via cPanel | For scheduler |
| Persistent Node | Shared: usually NOT | Passenger/fpm only |
| Storage | Shared: 1–100GB | Plan-bound |
| Process | Shared: 1–2 | Passenger/Apache mod_php |

## Decision Procedure
1. Enumerate host type from hosting-capability input.
2. Score axes.
3. Select architecture pattern:
   - **Laravel shared**: Laravel 13 + PHP 8.2+ + MySQL/MariaDB + file cache + mod_php/Passenger + mod_rewrite + scheduled task.
   - **Livewire custom admin**: Livewire + Inertia or Livewire Blade components, no external React build.
   - **React admin**: React + Refine, build assets in CI, serve static via PHP SPA fallback or Vite + static hosting.
4. Document fallback: if Redis required by chosen framework → deploy VPS/Cloud instead.

## Shared-Hosting-First Rule
- Default stack for typical professional site: **Laravel + PHP 8.2+ + MySQL/MariaDB + Livewire/Filament + Tailwind + Vite + mod_rewrite + file cache**.
- Node.js stacks require Node runtime + Passenger or container; not assumed on shared.

## Fallbacks
- Next.js SSR / Payload / Strapi → VPS/cloud/self-hosted (not shared).
- Static frontend + static hosting → shared.

## Deliverables
- `HOSTING_ARCHITECTURE_DECISION.md` — chosen stack per project.
- Capability matrix update: `docs/SHARED_HOSTING_COMPATIBILITY_MATRIX.md`.

## Validation
- Evidence: toolchain check (PHP version, DB, Redis, Node runtime per host).
- Blocked if host denies requested capabilities — document alternative.

## Failure Recovery
- Capability gap → propose VPS/Node advanced path; do not fake shared-host support.

## References
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\laravel-production-engineering\SKILL.md` (to be created)
- `C:\Users\lenovop50\Documents\GitHub\global/docs/SHARED_HOSTING_COMPATIBILITY_MATRIX.md`