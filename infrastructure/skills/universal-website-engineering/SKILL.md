---
name: universal-website-engineering
description: Master umbrella skill for the reusable Universal Web Engineering Ecosystem — requirements research, architecture selection, GitHub integration, frontend design, custom admin, backend, database, auth/RBAC, API integration, SEO/performance/accessibility, testing, production build, shared hosting, deployment, monitoring/backup, security, and hosting integration.
---

# Universal Website Engineering

**Scope**: Universal — reusable across all future independent professional website projects.

## Purpose
Coordinate all engineering capability areas for a complete website lifecycle:

1. Requirements research → `web-requirements-research`
2. Architecture selection → `web-architecture-selection`
3. GitHub repository validation → `github-repository-integration`
4. Frontend design → `frontend-design-engineering`
5. Custom admin → `custom-admin-panel-engineering` / `admin-panel-engineering`
6. Backend → `backend-engineering`
7. Database → `database-design`
8. Auth/RBAC → `authentication-authorization`
9. API integration → `api-integration-engineering`
10. SEO → `web-seo-engineering`
11. Performance → `web-performance-engineering`
12. Accessibility → `web-accessibility-engineering`
13. Testing → `web-automated-testing`
14. Production build → `web-production-build`
15. Shared hosting → `shared-hosting-deployment`
16. Monitoring/backup/recovery → `website-monitoring-backup-recovery`
17. Security → `php-security-engineering` / `web-security-auditing`
18. Hosting integration → `hosting-integration-engineering`
19. Deployment/rollback → `deployment-rollback-and-recovery`
20. Hosting architecture → `shared-hosting-architecture`

## Activation Criteria
- New professional website with custom admin panel on shared hosting.
- Project requirements must be gathered before architecture selection.
- Existing global infrastructure must be healthy (MCP, skills, commands) before workflow start.

## Required Order
Execute in sequence. Do not skip:

1. `web-requirements-research`
2. `web-architecture-selection`
3. `github-repository-integration`
4. `frontend-design-engineering`
5. `admin-panel-engineering` or `custom-admin-panel-engineering`
6. `backend-engineering`
7. `database-design`
8. `authentication-authorization`
9. `api-integration-engineering`
10. `web-performance-engineering`
11. `web-accessibility-engineering`
12. `web-automated-testing`
13. `web-production-build`
14. `shared-hosting-deployment`
15. `website-monitoring-backup-recovery`
16. `deployment-rollback-and-recovery`

## Gate Rules
- Architecture must be shared-hosting-first unless capability matrix justifies otherwise.
- Admin panel must be custom; frameworks are foundations, not final UI.
- Security gates before production build.
- Deployment only after full validation battery PASS or BLOCKED-aware status.
- Never modify MiniRoyal/deltadashtnew/Fashion Commerce Lab as implementation targets.

## Handoff
- To final acceptance: run `web-automated-testing` + `web-production-build`.
- To deploy: run `shared-hosting-deployment` + `deployment-rollback-and-recovery`.

## Failure Recovery
- If a capability cannot be satisfied on shared hosting, return a capability-matrix decision (VPS/Node advanced).
- Never silently substitute an unsupported architecture.

## References
- `C:\Users\lenovop50\.config\kilo\skills\web-requirements-research\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\web-architecture-selection\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\shared-hosting-deployment\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\web-automated-testing\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\web-production-build\SKILL.md`