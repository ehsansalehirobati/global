---
name: cpanel-performance-diagnostics
description: cPanel performance diagnostics — resource usage analysis (disk I/O, bandwidth, CPU), bottleneck identification, website speed profiling, load average, MySQL slow query analysis, process inspection, cron timing, resource optimization, PHP-FPM status, Apache status, QUIC/HTTP/2/3 checks.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Performance Diagnostics

## Purpose

Analyze cPanel hosting resource usage and identify performance bottlenecks.

## Key Operations

| Metric | Source | Action |
|--------|--------|--------|
| Disk I/O | `top`, `iotop`, disk stats | Optimize storage/cleanup |
| Bandwidth | `Bandwidth::get_bandwidth_for_user` | Audit usage |
| CPU load | `uptime`, `top` | Optimize scripts |
| Load average | `uptime`, `w` | Identify spikes |
| MySQL slow queries | `mysql slow_query_log` | Optimize queries |
| Processes | `ps aux`, UAPI | Identify hogs |
| Cron timing | `crontab -l`, `cron -l` | Audit/optimize |
| PHP-FPM status | `pm.status` | Tune `max_children` |
| Apache status | `server-status` | Tune `MaxClients` |
| HTTP version | `mod_http2`, `mod_quic` | Enable HTTP/2/3 |

## Diagnostics Commands

- `top`, `htop` — process inspection
- `iotop`, `iftop` — disk/network I/O
- `mysqldumpslow` — slow query analysis
- `php -m`, `php -i` — PHP extension check
- `apachectl status`, `apachectl -M` — Apache modules
- `cpmove` — migration tools

## Safety

- All optimizations require approval.
- Do not modify production configs without approval.