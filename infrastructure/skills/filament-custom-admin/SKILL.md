---
name: filament-custom-admin
description: Custom Filament administration panel engineering — login, RBAC, dashboard, CRUD, tables, audit logs, settings, multilingual/RTL, shared-hosting constraints, while retaining custom visual design.
---

# Custom Filament Admin Panel

**Scope**: Laravel custom administration panel on shared hosting.

## Purpose
Use Filament as a powerful foundation but enforce a CUSTOM admin appearance and behavior.

## Required Capabilities Coverage
| Capability | Implementation |
|-----------|----------------|
| Login / recovery | Filament auth + password reset + MFA + rate limit |
| User management | Filament resources + Spatie/Laravel teams roles |
| RBAC | Roles, permissions, policies; backend enforcement |
| Dashboard | Filament widgets + custom widgets |
| Analytics | Custom widgets/Charts |
| Navigation | Custom groups/items |
| CRUD | Resources with forms/tables |
| Advanced tables | Filament tables: filters, bulk actions, pagination |
| Search/filter | Table query |
| Bulk operations | BulkAction |
| File management | Media Library / uploads |
| Notifications | Filament notifications + DB notifications |
| Audit trail | Activity log / custom audit model |
| Settings | Filament settings + DB config |
| API management | Internal API + auth |
| Import/export | Filament export/import |
| Backup management | Laravel Backup |
| Responsive | Filament responsive layout |
| Persian RTL | dir=rtl, lang=fa-IR, Vazirmatn |
| Accessibility | Filament components + a11y checks |

## Custom Design Rule
- Do NOT ship Filament default UI blindly.
- Register custom theme/styles while keeping Filament behavior.
- Must look custom per project; custom branding.

## Hosting Constraints
- Filament + Livewire server-rendered; compatible with shared hosting (PHP + DB + file cache).
- Filament v4 requires Laravel 11+; PHP 8.2+.

## Validation
- Auth flow tests (login, 403 on unauthorized role).
- RBAC backend policy tests.

## References
- `C:\Users\lenovop50\.config\kilo\skills\laravel-production-engineering\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\custom-admin-panel-engineering\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\authentication-authorization\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\web-accessibility-engineering\SKILL.md`