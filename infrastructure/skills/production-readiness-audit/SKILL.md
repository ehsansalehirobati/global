---
name: production-readiness-audit
description: Reusable production readiness audit — full gate sequence: typecheck, lint, tests, build, security, accessibility, performance, deployment simulation, monitoring, backup, incident recovery; pass criteria and evidence requirements.
---

# Production Readiness Audit

**Scope**: Universal — production readiness for websites.

## Gate Sequence
1. `web-requirements-research` verified scope.
2. `web-architecture-selection` verified.
3. `web-automated-testing` PASS/FAIL/BLOCKED evidence.
4. `web-production-build` PASS evidence.
5. `web-security-auditing` PASS/FAIL.
6. `web-accessibility-auditing` PASS/FAIL (via web-accessibility-engineering).
7. `web-performance-engineering` PASS/BUDGET.
8. `deployment-rollback-and-recovery` verified.
9. `website-monitoring-backup-recovery` verified.
10. `hosting-integration-engineering` verified where runtime available.

## Evidence Requirements
- Command outputs (tsconfig, test runners, build, lint).
- Audit reports.
- Backup/restore drill.
- Health check evidence.

## Decision
- **PRODUCTION READY** only with all required gates GREEN and no BLOCKED-unresolved items.
- Otherwise return NOT READY with gap list.

## References
- `C:\Users\lenovop50\.config\kilo\skills\web-production-build\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\deploy-readiness\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\website-monitoring-backup-recovery\SKILL.md`

## Failure Recovery
- Any RED gate → fix or formally ACCEPT risk with documented rationale.
- Risk acceptance must be documented; no silent acceptance.
- If evidence unavailable → mark NOT VERIFIED.