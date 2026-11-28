---
name: cpanel-dashboard-navigation
description: cPanel dashboard navigation and feature discovery — home page sections, sidebar categories, resource usage widgets, statistics (AWStats, Webalizer, Analog), metrics, error logs, notifications, preferences, branding, feature list via UAPI, version detection, theme detection (Jupiter/Paper Lantern).
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Dashboard Navigation

## Purpose

Navigate the cPanel dashboard, discover all available features, and extract account metadata programmatically.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Get dashboard sections | UI parse / UAPI `Branding::get_features` | STRUCTURAL |
| Resource usage (disk, bandwidth, inodes) | UAPI `Quota::get_quota_info`, `Bandwidth::get_bandwidth_for_user` | STRUCTURAL |
| Statistics & metrics | UAPI `Stats::get_stats`, AWStats, Webalizer, Analog | STRUCTURAL |
| Error logs | UAPI `ErrorLog::get_error_log`, raw access logs | STRUCTURAL |
| Notifications | UAPI `Contact::list_contacts`, notification preferences | STRUCTURAL |
| Preferences | UAPI `UserPrefs::get_preferences` | STRUCTURAL |
| Version & theme | UI header / UAPI `VersionControl::get_version` | STRUCTURAL |

## UAPI Endpoints

- `Branding::get_features` — list available features
- `Quota::get_quota_info` — disk usage
- `Bandwidth::get_bandwidth_for_user` — bandwidth
- `Stats::get_stats` — statistics links
- `ErrorLog::get_error_log` — error log
- `Contact::list_contacts` — notification contacts
- `UserPrefs::get_preferences` — user preferences

## Feature Discovery Output

```json
{
  "account": "username",
  "theme": "jupiter",
  "cpanel_version": "118.0.x",
  "features": ["domains", "subdomains", "email", "mysql", "phpmyadmin", "file_manager", "git", "terminal", "cron"],
  "unavailable": ["whm", "cloudflare", "wp_toolkit"],
  "restricted": ["ssh", "api_tokens"],
  "resources": {"disk_used_mb": 1234, "disk_limit_mb": 10240, "bandwidth_used_mb": 56, "bandwidth_limit_mb": 102400}
}
```

## Safety

- Read-only discovery; no mutations.
- No credentials in output.