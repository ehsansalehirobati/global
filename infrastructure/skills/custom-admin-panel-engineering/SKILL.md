---
name: custom-admin-panel-engineering
description: Reusable custom admin panel engineering methodology — must produce a project-specific admin UI using reusable foundations while retaining full control over design, navigation, CRUD, tables, bulk ops, audit, settings, responsive, RTL, accessibility.
---

# Custom Admin Panel Engineering

**Scope**: Universal — independent custom admin panel build.

## Purpose
Methodically build a fully custom administration panel, not merely install a starter.

## Workflow
1. Requirements: modules, users/roles, permissions.
2. Foundation selection: Laravel Filament / Livewire / React Refine / custom.
3. Architecture: routes, controllers/services, models, policies.
4. UI: layout, navigation, dashboard, CRUD screens, tables, bulk actions, file, notifications, audit, settings.
5. Auth/RBAC: backend enforcement.
6. Responsive + RTL (Persian) + Accessibility.
7. Testing: unit + feature + a11y.
8. Build + deploy.

## Custom Design Requirement
- Custom visual design per project.
- Reusable foundations only as underlying logic.
- No default-dashboard lock-in.

## Support Matrix
- Laravel + Filament
- Laravel + Livewire
- React + Refine
- React + custom
- Verified alternatives

## Validation
- Backend authorization tests (not UI-only).
- E2E admin flows (login, RBAC denial, CRUD).

## Failure Recovery
- Unknown foundation → evaluate alternatives via `github-repository-integration`.

## References
- `C:\Users\lenovop50\.config\kilo\skills\filament-custom-admin\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\admin-panel-engineering\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\custom-authentication-and-rbac\SKILL.md` (to create)
- `C:\Users\lenovop50\.config\kilo\skills\web-accessibility-engineering\SKILL.md`