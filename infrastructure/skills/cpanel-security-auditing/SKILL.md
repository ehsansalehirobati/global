---
name: cpanel-security-auditing
description: cPanel security auditing — IP Blocker, Directory Privacy, Hotlink protection, Leech protection, ModSecurity, 2FA, password security, API token audit, SSH key audit, FTP security, backup protection, permission audits, account-level security scan, security report generation.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Security Auditing

## Purpose

Conduct comprehensive security auditing of cPanel accounts.

## Key Operations

| Security Area | Check | Method |
|--------------|-------|--------|
| IP Blocker | Blocked IPs list | UI / UAPI `ModSecurity::status` |
| Directory Privacy | Password-protected dirs | UI |
| Hotlink protection | Referrer blocking | UI / UAPI |
| Leech protection | Suspend on password change | UI |
| ModSecurity | Rule status, enabled rules | UAPI `ModSecurity::status` |
| 2FA | Two-factor status | UI |
| Password strength | Policy enforcement | UI |
| API tokens | Token inventory + age | UAPI `API::list_tokens` |
| SSH keys | Key fingerprint audit | UI / SSH |
| FTP security | Passive mode, brute force | FTP client test |
| Backup protection | Encryption, retention | UI |
| Permission audit | File/dir ownership | `ls -la`, UAPI |

## Safety

- All security changes require approval.
- Do not modify production security settings without explicit approval.
- Audit results are read-only unless mutation is approved.