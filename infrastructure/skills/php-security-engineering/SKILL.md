---
name: php-security-engineering
description: Reusable PHP web security engineering — input validation, output encoding, SQL injection, XSS, CSRF, file upload security, auth hardening, secrets handling, OWASP mapping for shared hosting PHP stacks.
---

# PHP Security Engineering

**Scope**: PHP web applications on shared hosting / VPS.

## Required Controls
- Input validation at boundary.
- Output encoding to context.
- SQL injection prevention (prepared statements).
- XSS prevention (context encoding).
- CSRF tokens.
- AuthN/AuthZ hardening.
- Rate limiting.
- File upload validation (MIME, size, extension, storage outside webroot).
- Secrets handling (env, no commit).
- HTTPS/HSTS/CSP.
- Audit logging.
- Security headers via hosting adapter.

## OWASP Alignment
- A01 Broken Access Control → RBAC policies.
- A02 Cryptographic Failures → TLS, hashing.
- A03 Injection → prepared statements.
- A04 Insecure Design → threat model.
- A05 Security Misconfiguration → prod config.
- A06 Vulnerable Components → updates.
- A07 Auth Failures → MFA, rate limit.
- A08 Software/Supply Chain → deps, SRI.
- A09 Logging Failures → audit.
- A10 SSRF → outbound calls.

## Validation
- Security scan (SAST/dependency).
- Runtime probes.
- Authz tests.

## Failure Recovery
- Vulnerability found → patch, retest, re-audit; rollback plan.
- If evidence insufficient → NOT VERIFIED.

## References
- `C:\Users\lenovop50\.config\kilo\skills\web-security-auditing\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\authentication-authorization\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\web-accessibility-engineering\SKILL.md`

## Operational Limits
- OWASP alignment per version; no blanket compliance claim without evidence.