---
name: cpanel-complete-administration
description: Complete cPanel shared-hosting administration — dashboard, domains, DNS, files, databases, email, security, software/runtime, backup/recovery, Git, Terminal, UAPI automation, feature discovery matrix, and safe read-only diagnostics.
metadata:
  type: skill
  domain: hosting
  status: CONFIGURED
  verified_level: STRUCTURAL
---

# cPanel Complete Administration

## Purpose

Provide a single, authoritative capability for administering a cPanel shared-hosting account end-to-end, covering every documented feature area, distinguishing available/unavailable/restricted/untested capabilities, and driving safe read-only diagnostics plus authorized mutations through UAPI, API 2 (legacy only), SSH, Git, `.cpanel.yml`, FTP/FTPS/SFTP, and the cPanel UI.

## Operating Rules

- Never invent UAPI endpoints or parameters. Validate every call against https://api.docs.cpanel.net/ before execution.
- Never perform production mutations without explicit approval (see SECURITY_AND_APPROVAL_MATRIX).
- Prefer read-only UAPI calls for discovery; use API 2 only where legacy compatibility requires it.
- Use WHM API only when authorized WHM access exists.
- Treat all credentials as secrets; never log or persist tokens.
- Feature discovery is mandatory before any operation; build a live feature matrix per account.

## Feature Coverage Matrix

| Area | Features | Verification Level |
|------|----------|--------------------|
| Account & Dashboard | dashboard, feature discovery, account info, resource usage, disk usage, bandwidth, statistics, errors, metrics, logs, notifications, preferences | STRUCTURAL |
| Domains | domains, subdomains, addon domains, aliases, redirects, document roots, domain management, DNS Zone Editor, A/AAAA/CNAME/MX/TXT/SPF/DKIM/DMARC, NS diagnostics, SSL validation | STRUCTURAL |
| File Management | File Manager, navigation, upload/download, extract/compress, rename/copy/move, permissions, ownership, hidden files, symlinks, FTP accounts, backups, quota, public_html, private dirs, safe docroot | STRUCTURAL |
| Databases | MySQL Wizard, MySQL Databases, users, privileges, phpMyAdmin, export/import, backup/restore, connection troubleshooting, MySQL/MariaDB compat, remote access | STRUCTURAL |
| Email | Email Accounts, Forwarders, Routing, Autoresponders, Default Address, Mailing Lists, Track Delivery, Filters, Spam Filters, Deliverability, SPF/DKIM/DMARC, SMTP diagnostics, IMAP/POP3, Webmail, quotas | STRUCTURAL |
| Security | SSL/TLS, SSL/TLS Status, Manage SSL Hosts, 2FA, passwords, IP Blocker, Directory Privacy, Hotlink, Leech, ModSecurity, SSH Access, API Tokens, FTP security, backup protection, permission audits | STRUCTURAL |
| Software & Runtime | MultiPHP Manager, MultiPHP INI Editor, extensions, PHP compat, Composer, Perl/Python/Ruby, Node.js App Manager, Cron, startup, env vars, PHP config, resource limits | STRUCTURAL |
| Backup & Recovery | Backup, Backup Wizard, full/partial, home dir, DB, email, restore, disaster recovery, recovery validation | STRUCTURAL |
| Advanced | Git Version Control, `.cpanel.yml`, Terminal, Cron, MIME Types, Apache Handlers, Indexes, Error Pages, Raw Access Logs, Metrics, Track DNS, SSH keys, API access, Application Manager | STRUCTURAL |

## Automation Interfaces

- UAPI: https://api.docs.cpanel.net/
- API 2 (legacy only): https://api.docs.cpanel.net/api2/
- WHM API (only with authorized WHM access)
- cPanel API tokens
- cPanel CLI where supported
- SSH commands
- Git Version Control + `.cpanel.yml`
- FTP/FTPS/SFTP alternatives

## Reusable Automation Operations

1. Domain creation/management (authorized only)
2. Database creation + user privileges
3. Email account management
4. DNS record inspection (read-only)
5. SSL inspection
6. File uploads
7. Backup operations
8. Cron management
9. Git deployment
10. Application health checks
11. Resource usage inspection

## Feature Discovery Protocol

Before any operation, discover and record:

- Available features (list from cPanel home + UAPI `Branding::get_features`)
- Unavailable features (not present in UI/API)
- Restricted features (require provider elevation)
- Untested features (no live verification possible)

## Safety

- All mutations require approval.
- All destructive operations require explicit approval.
- Never bypass cPanel/WHM security, UAC, or provider restrictions.
- Never access production without authorization.

## Related Skills

- cpanel-dashboard-navigation
- cpanel-domain-management
- cpanel-dns-management
- cpanel-file-manager
- cpanel-ftp-sftp-management
- cpanel-database-management
- cpanel-email-management
- cpanel-ssl-security
- cpanel-php-runtime
- cpanel-nodejs-runtime
- cpanel-cron-automation
- cpanel-backup-recovery
- cpanel-git-deployment
- cpanel-uapi-automation
- cpanel-troubleshooting
- cpanel-performance-diagnostics
- cpanel-security-auditing

## References

- https://api.docs.cpanel.net/
- https://docs.cpanel.net/
- https://support.cpanel.net/
