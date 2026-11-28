---
name: authentication-authorization
description: Complete authentication and authorization system — identity providers, OAuth2/OIDC, JWT/session auth, RBAC/ABAC, MFA, passwordless, social login, token refresh, revocation, and audit logging for web applications.
---

# Authentication & Authorization

**Scope**: Universal — identity and access control for any web application.

## Authentication Methods

### 1. Credentials (Email/Password)
- Argon2id hashing (memory-hard, configurable params)
- Rate limiting: 5 attempts/IP/15min, 20/account/hour
- Breach detection: HaveIBeenPwned API on registration/login
- Password policy: min 12 chars, no common patterns, zxcvbn score ≥ 3

### 2. Passwordless (Magic Link / OTP)
- Email/SMS OTP (6-digit, 10-min expiry, rate-limited)
- Magic links (JWT in URL, 15-min expiry, single-use)
- WebAuthn/Passkeys (FIDO2) — primary for high-security apps

### 3. Social / Federated Login
- OAuth2/OIDC: Google, GitHub, Microsoft, Apple, Iranian providers (Digipay, etc.)
- PKCE mandatory for public clients
- State parameter for CSRF protection
- Account linking (merge identities, preserve data)

### 4. Multi-Factor Authentication (MFA)
- TOTP (RFC 6238) — authenticator apps
- WebAuthn/Passkeys — phishing-resistant
- Backup codes (10 single-use, stored hashed)
- Recovery: email verification + support escalation

## Session Management

### JWT (Stateless)
```json
// Access token (15 min)
{ "sub": "user_123", "roles": ["admin"], "perms": ["users:read"], "jti": "token_abc", "exp": 1700000000 }
// Refresh token (30 days, rotated)
{ "sub": "user_123", "type": "refresh", "jti": "refresh_xyz", "exp": 1702592000 }
```
- RS256 asymmetric signing (JWKS endpoint for verification)
- Short-lived access tokens (15 min), rotating refresh tokens
- Token revocation via denylist (Redis) or short expiry + refresh rotation

### Session Cookies (Stateful)
- `HttpOnly; Secure; SameSite=Strict; Path=/`
- Signed + encrypted (AES-256-GCM)
- CSRF: Double-submit cookie + header (`X-CSRF-Token`)
- Sliding expiry (refresh on activity, max 30 days)

## Authorization Models

### RBAC (Role-Based)
```typescript
type Permission = `${Resource}:${Action}`; // users:create, orders:read:own
type Role = "superadmin" | "admin" | "manager" | "editor" | "viewer";

// Role → Permissions mapping (config-driven)
const ROLE_PERMISSIONS: Record<Role, Permission[]> = {
  superadmin: ["*:*"],
  admin: ["users:*", "orders:*", "settings:read"],
  manager: ["orders:read", "orders:update", "reports:read"],
  editor: ["content:create", "content:update:own"],
  viewer: ["*:read"]
};
```

### ABAC (Attribute-Based)
- Policies: `user.department === resource.department && user.level >= resource.sensitivity`
- Engine: OPA (Rego) or Casbin for complex rules
- Context: user, resource, environment, time

### Resource-Level (Ownership)
- `owner_id` on entities
- Policy: `user.id === resource.owner_id || user.hasRole('admin')`
- Scoped queries: `WHERE owner_id = ? OR user_has_role('admin')`

## Implementation Patterns

### Next.js / React (App Router)
- Server components for auth checks
- Middleware for route protection
- Server actions for mutations
- `next-auth` v5 or custom with `iron-session`

### Node.js (Fastify/NestJS)
- Guards/Decorators: `@RequireAuth()`, `@RequirePerm('users:create')`
- Global auth middleware with context injection
- Passport.js strategies or native JWT validation

### PHP (Laravel)
- Sanctum for SPA (session + token)
- Passport for OAuth2 server
- Gates/Policies for authorization
- Fortify for scaffolding

## Security Hardening
- **Brute force**: IP + account lockout, exponential backoff
- **Session fixation**: Regenerate ID on privilege change
- **Token binding**: Bind refresh token to device fingerprint
- **Concurrent sessions**: Limit (default 5), revoke oldest
- **Audit log**: Every auth event (login, logout, MFA, password change, token revoke) with IP, UA, geo

## Deliverables
- `AUTH_ARCHITECTURE.md` — flows, token lifecycles, providers
- `PERMISSIONS_MATRIX.md` — roles × resources × actions
- `MFA_SETUP.md` — enrollment, recovery, admin override
- `SECURITY_HARDENING.md` — rate limits, lockouts, audit config
- `INTEGRATION_GUIDE.md` — frontend/backend integration patterns

## When Invoked
Run early — auth is foundational. Feeds backend middleware, frontend guards, admin panel RBAC.