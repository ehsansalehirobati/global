---
name: ecommerce-security-engineering
description: Mandatory security controls for fashion commerce — authentication, authorization, rate limiting, input validation, CSRF, XSS prevention, SQL injection prevention, fraud prevention, audit logging, security headers.
---

# E-Commerce Security Engineering

**Scope**: Applying mandatory security controls to the fashion commerce storefront and backend.

## Activation Conditions
- Implementing auth/login/register
- Checkout/payment endpoints
- Admin panel / RBAC
- File upload handling
- Any server-side form/API endpoint
- Content delivery / headers

## Expertise
Cybersecurity Engineer, Backend Engineer, QA Engineer.

## Mandatory Controls (from SECURITY_AUDIT.md)

### Authentication & Authorization
- [ ] JWT with short access tokens + refresh rotation
- [ ] Admin MFA (TOTP)
- [ ] RBAC: customer / admin / manager / support
- [ ] HttpOnly Secure SameSite cookies

### API Security
- [ ] Rate limiting per IP + per endpoint
- [ ] Input validation (all endpoints)
- [ ] CSRF protection (SameSite=Strict + token)
- [ ] SQL injection prevention (parameterized queries / Prisma)
- [ ] XSS prevention (React escaping + CSP)
- [ ] SSRF protection (URL allowlist)
- [ ] Request size limits
- [ ] CORS strict origin policy

### Payment Security
- [ ] Server-side payment verification ONLY
- [ ] Idempotent callbacks
- [ ] Server-side amount validation
- [ ] Append-only transaction logging
- [ ] Duplicate callback protection
- [ ] Webhook signature verification

### Secrets
- [ ] Env vars only; never log secrets
- [ ] `.env.local` gitignored
- [ ] Secret manager for production

### File Uploads
- [ ] MIME type + size validation
- [ ] Virus scan
- [ ] Outside webroot storage
- [ ] Signed CDN URLs

### Security Headers
- [ ] CSP, HSTS, X-Content-Type-Options, X-Frame-Options, Referrer-Policy, Permissions-Policy

### Fraud Prevention
- [ ] Duplicate transaction detection
- [ ] Unusual order pattern detection
- [ ] IP velocity limits
- [ ] Coupon abuse prevention
- [ ] Inventory reservation timeouts

### Monitoring & Logging
- [ ] Admin action audit log (who/what/when/IP)
- [ ] Payment event logging
- [ ] Failed login logging
- [ ] Sentry error tracking
- [ ] Uptime monitoring

### Security Testing (mock env only)
- [ ] SQL injection → rejected
- [ ] XSS → escaped
- [ ] CSRF → rejected
- [ ] Payment amount tamper → rejected
- [ ] Duplicate callback → idempotent
- [ ] Rate limit → 429
- [ ] Unauth admin → 401
- [ ] Path traversal → blocked

## License & Security Warnings
- Semgrep LGPL (SAST), gitleaks MIT, Trivy Apache — CI use only.
- Never run security scans against production without authorization.
- Mock environment only for penetration testing.

## Troubleshooting
- Callback signature validation fails → re-verify merchant secret.
- Rate limit false positives → adjust thresholds per IP.