---
name: web-security-auditing
description: Reusable website security auditing — automated and manual checks, OWASP Top 10 coverage, dependency audits, headers, secrets scanning, auth testing, runtime probes, report format.
---

# Web Security Auditing

**Scope**: Universal website security auditing.

## Audit Areas
- Headers (CSP, HSTS, X-Frame-Options, X-Content-Type-Options, Referrer-Policy, Permissions-Policy).
- CORS policy.
- Authentication/session security (cookie flags, rotation, lockout, MFA).
- Authorization (RBAC).
- Secrets scanning (git history, env files).
- Dependency vulnerability scan.
- Input handling.
- Rate limiting.
- File handling.
- Audit logs.

## Process
1. Static scan (deps, headers via tooling).
2. Code review.
3. Dynamic runtime probes.
4. Auth flows (login, MFA, lockout, session).
5. Report per severity with remediation.

## Report Format
- Findings: id, severity, CWE, area, evidence, remediation, status.

## Failure Recovery
- Findings → patch → retest → re-audit.
- If tooling unavailable → manual evidence only; mark NOT TESTED.

## References
- `C:\Users\lenovop50\.config\kilo\skills\php-security-engineering\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\authentication-authorization\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\hosting-integration-engineering\SKILL.md`

## Operational Limits
- Audit findings require evidence; absence of evidence is NOT pass.