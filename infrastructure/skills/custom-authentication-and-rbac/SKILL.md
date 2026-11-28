---
name: custom-authentication-and-rbac
description: Reusable custom authentication and authorization — login/password/MFA/social/passwordless, sessions/JWT, RBAC/ABAC, policies, rate limiting, audit, lockout, recovery flows.
---

# Custom Authentication and RBAC

**Scope**: Universal — custom auth & access control for websites.

## Flows
- Credentials login (hash, pepper, iterations).
- MFA (TOTP).
- Password reset.
- Lockout policy.
- Session/JWT handling with rotation.
- Social login (if adopted).
- Passwordless (if adopted).

## Authorization
- Roles (RBAC) + permissions.
- Policies/services.
- Auditable actions.

## Validation
- Authn unit tests, authz policy tests, lockout tests, MFA tests.

## References
- `C:\Users\lenovop50\.config\kilo\skills\custom-admin-panel-engineering\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\laravel-production-engineering\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\web-security-auditing\SKILL.md`

## Operational Limits
- MFA provider adapters required; default TOTP.

## Failure Recovery
- Key loss / lockout recovery → documented recovery flow.
- If MFA recovery ambiguous → NOT TESTED.