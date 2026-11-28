---
name: cpanel-troubleshooting
description: cPanel troubleshooting — error log analysis, HTTP error diagnosis (403/404/500/502), permission issue resolution, PHP error diagnosis, DNS troubleshooting, email delivery issues, resource limit diagnosis, SSL errors, connection issues, corrective actions.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Troubleshooting

## Purpose

Diagnose and resolve common cPanel hosting issues.

## Key Operations

| Issue | Diagnosis Method | Corrective Action |
|-------|------------------|-------------------|
| HTTP 403/404/500/502 | Error logs, `.htaccess` inspection | Fix permissions/rules/PHP |
| Permissions | `ls -la`, chmod | Correct to 644/755 |
| PHP errors | Error log, php.ini | Fix code/config |
| DNS issues | Zone Editor, nslookup | Fix records/propagation |
| Email delivery | Track Delivery, SPF/DKIM/DMARC | Fix records/filters |
| Resource limits | Quota, bandwidth | Upgrade/optimize |
| SSL errors | SSL Hosts, cert check | Reinstall/renew cert |
| Connection issues | FTP/SFTP test | Fix credentials/firewall |

## Diagnostics Protocol

1. Inspect error log (UAPI `ErrorLog::get_error_log`)
2. Check raw access logs
3. Inspect `.htaccess` and file permissions
4. Check PHP runtime version/extensions
5. Check DNS records
6. Check email deliverability records
7. Check resource quotas

## Safety

- All corrective actions require approval.
- Do not modify production files without approval.