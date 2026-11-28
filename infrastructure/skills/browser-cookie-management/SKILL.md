---
name: browser-cookie-management
description: Browser cookie management — getCookies, setCookies, removeCookies, clearCookies, context.cookieStore, per-context cookies, session vs persistent cookies, domain/path/expiry handling, secure flags, httpOnly handling, cookie security, cookie persistence policy.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser Cookie Management

## Purpose

Manage browser cookies with security flags and context isolation.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Get cookies | `context.cookies()` / `context.getCookies()` | STRUCTURAL |
| Set cookie | `context.setCookie()` / `context.addCookies()` | STRUCTURAL |
| Remove cookie | `context.removeCookie()` | STRUCTURAL |
| Clear cookies | `context.clearCookies()` / `context.clear()` | STRUCTURAL |
| Cookie store | `context.cookieStore()` | STRUCTURAL |
| Per-context | Context isolation | STRUCTURAL |
| Session cookies | Ephemeral contexts | STRUCTURAL |
| Persistent cookies | Context persistent | STRUCTURAL |
| Security flags | secure, httpOnly, sameSite, domain, path, expires | STRUCTURAL |

## Safety

- Cookies from sensitive domains require explicit approval for manipulation.
- Never persist session cookies to disk unless approved.