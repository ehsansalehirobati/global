---
name: admin-panel-engineering
description: Complete custom administration panel engineering — role-based dashboards, CRUD interfaces, data tables with sorting/filtering/export, forms with validation, audit logs, settings management, and multi-tenant support.
---

# Admin Panel Engineering

**Scope**: Universal — builds production-ready admin panels for any domain.

## Architecture Patterns

### 1. Layout System
- **Sidebar Navigation**: Collapsible, role-based menu items, nested groups
- **Top Bar**: User menu, notifications, search, theme toggle, locale switcher
- **Content Area**: Responsive grid, breadcrumb, page header with actions
- **Responsive**: Sidebar → drawer on mobile (< 1024px)

### 2. RBAC Integration
```typescript
// Permission model
type Permission = `${Resource}:${Action}`; // e.g., "users:create", "orders:read"
type Role = "superadmin" | "admin" | "manager" | "editor" | "viewer";

// Route guards
<Route path="/admin/users" element={<RequirePerm permission="users:read" />}>
```

### 3. CRUD Interface Generator
From schema definition → full CRUD UI:
- **List**: DataTable with sort, filter, search, pagination, bulk actions, export (CSV/Excel/PDF)
- **Create**: Form with validation, relation pickers, image upload, rich text
- **Read**: Detail view with tabs, related records, audit timeline
- **Update**: Pre-filled form, dirty tracking, optimistic locking
- **Delete**: Soft delete with confirmation, restore from trash

### 4. DataTable Features
- Server-side pagination, sorting, filtering
- Column visibility, reordering, pinning
- Row selection (single/multi) with bulk actions
- Inline editing for simple fields
- Export: CSV, Excel (xlsx), PDF (with branding)
- Virtual scrolling for 10k+ rows

### 5. Form Engineering
- Schema-driven (Zod/Yup) → React Hook Form / TanStack Form
- Field types: text, textarea, rich-text (TipTap), select, multi-select, date/time, file upload, image cropper, color picker, switch, slider, tags, JSON editor
- Conditional fields, dependent validation, async validation
- Draft autosave (localStorage + server sync)

### 6. Audit & Activity
- Immutable audit log: `who`, `what`, `when`, `before`, `after`, `ip`
- Entity-level history with diff view
- User activity timeline
- Export for compliance

### 7. Settings Management
- App settings (grouped, typed, validated)
- User preferences (theme, language, notifications)
- Role/permission matrix editor
- Integration credentials (encrypted at rest)

### 8. Multi-Tenant Support
- Tenant context switcher
- Data isolation (row-level security / schema-per-tenant)
- Tenant-specific branding, settings, features
- Superadmin cross-tenant views

## Tech Stack Options
| Stack | Frontend | Backend | Best For |
|-------|----------|---------|----------|
| React Admin | React + MUI/RHF | Any REST/GraphQL | Rapid dev, customizable |
| Refine | React + Ant Design/MUI | Any + providers | Enterprise, extensible |
| AdminJS | React | Node.js + TypeORM/Prisma | Auto-generated from models |
| Custom | React/Vue/Svelte + TanStack | Custom API | Full control, unique UX |

## Deliverables
- `ADMIN_ARCHITECTURE.md` — layout, RBAC, data flow
- `CRUD_SCHEMAS/` — schema definitions per entity
- `COMPONENT_LIBRARY/` — admin-specific components
- `PERMISSIONS_MATRIX.md` — roles × resources × actions
- `AUDIT_LOG_SCHEMA.sql` — audit table definition

## When Invoked
Run when project requires administrative interface. Integrates with `authentication-authorization` and `database-design`.