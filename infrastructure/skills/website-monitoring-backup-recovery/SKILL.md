---
name: website-monitoring-backup-recovery
description: Website monitoring, automated backup, and recovery — uptime monitoring, synthetic transactions, error tracking, database backup with PITR, off-site storage, restore testing, and incident response for production web applications.
---

# Website Monitoring & Backup/Recovery

**Scope**: Universal — production readiness and incident response for any web application.

## Uptime Monitoring

### 1. External Uptime Services
| Service | Free Tier | Checks | Interval | Alerts |
|---------|-----------|--------|----------|--------|
| UptimeRobot | 50 monitors | HTTP(S), Ping | 5min | Email/SMS/Twitter |
| Pingdom | 3 monitors | HTTP(S), TCP, SSL | 1min | Email/SMS |
| Uptime KIOSIS | Unlimited | HTTP(S), Ping | 5min | Email/Slack/Telegram |
| Better Uptime | 1 monitor | HTTP(S), TCP, SSL, DNS | 1min | Slack/Email/SMS |
| Uptime.com | 5 monitors | HTTP(S), Ping, SSL, DNS | 5min | Slack/Email/SMS |

### 2. Self-Hosted Monitoring (Recommended for control)
```bash
# Node.js health check endpoint (Express)
app.get('/health/live', (req, res) => res.send('OK'));  // Kubernetes liveness
app.get('/health/ready', async (req, res) => {
  // Check DB, Redis, deps
  const dbOk = await checkDbConnection();
  const redisOk = await checkRedisConnection();
  if (dbOk && redisOk) res.send('OK'); else res.status(503).send('Not Ready');
});
```

### 2. Monitoring Metrics (Prometheus + Grafana)
| Metric | Type | Target | Alert |
|--------|------|--------|-------|
| `uptisity_duration_seconds` | Gauge | 100% (per check) | < 99.9% monthly |
| `http_request_duration_seconds` | Histogram | p95 < 500ms | p95 > 1s |
| `http_requests_total` | Counter | Monotonic increase | Sudden drop |
| `error_requests_total` | Counter | 4xx + 5xx | 5xx rate > 1% |
| `system_cpu_seconds_total` | Counter | — | > 80% avg |
| `system_memory_available_bytes` | Gauge | — | < 100MB free |

### 3. Alert Channels
- **Slack**: `#alerts` channel, daily digest
- **Email**: critical only, 24h digest
- **PagerDuty/OpsGenie**: On-call escalation
- **Telegram**: Bot notifications (for personal projects)

## Synthetic Transaction Monitoring

### Playwright Scripted Browser Journey
```typescript
// monitor-signup.ts
import { test, chromium } from '@playwright/test';

test('synthetic: signup flow', async () => {
  const browser = await chromium.launch();
  const page = await browser.newPage();
  await page.goto('https://example.com/signup');
  await page.fill('input[name="email"]', 'monitor@example.com');
  await page.fill('input[name="password"]', 'SecurePass123!');
  await page.click('button:has-text("Create Account")');
  await expect(page).toHaveURL('/dashboard');
  await expect(page.locator('.welcome')).toContainText('Welcome');
  await browser.close();
});
```

Schedule: GitHub Actions cron (`0 * * * *` = hourly) or dedicated host (`pm2`, `cron`).

### Uptime Robot + Custom Script
```bash
#!/bin/bash
# check.sh — run every 5min via cron
STATUS=$(curl -s -o /dev/null -w "%{http_code}" https://example.com)
if [ "$STATUS" != "200" ]; then
  # Webhook to Slack/PagerDuty
  curl -X POST -H "Content-type: application/json" \
    -d '{"text":"🚨 Uptime check failed: https://example.com returned '$STATUS'"}' \
    https://hooks.slack.com/services/XXX/XXX/XXX
fi
```

## Automated Backup Strategy

### Database Backup (PostgreSQL)
```bash
# Full backup with WAL (Point-in-Time Recovery)
pg_dump --no-owner --no-acl \
  --format=custom \
  --file="/backups/db/$(date +%Y%m%d_%H%M%S).dump" \
  production_db

# Compress & encrypt
gzip "/backups/db/$(date +%Y%m%d_%H%M%S).dump" |
openssl enc -aes-256-gcm -salt -pbkdf2 -pass pass:$PASSPHRASE \
  -out "/backups/db/$(date +%Y%m%d_%H%M%S).sql.gz.enc"

# Retention: keep 90 days locally, upload to off-site
# Remove files older than 90 days
find /backups/db/ -name "*.sql.gz.enc" -mtime +90 -delete
```

### Database Backup (MySQL / MariaDB)
```bash
# Logical dump (mysqldump)
mysqldump --single-transaction --routines --triggers \
  --user=db_user --password=db_pass production_db |
gzip > "/backups/db/$(date +%Y%m%d_%H%M%S).sql.gz"

# Encrypt same as PostgreSQL
```

### Files & Assets Backup
| Type | Path | Frequency | Retention |
|------|------|-----------|-----------|
| `public_html/` (static + PHP) | `/backups/site/` | Daily | 30 days |
| `uploads/` (user media) | `/backups/uploads/` | Daily | 90 days |
| `config/` (`.env`, `.htaccess`) | `/backups/config/` | Weekly | 13 weeks |
| `database/` (SQL dumps) | `/backups/db/` | Daily + weekly full | 365 days |
| `logs/` (access, error) | `/backups/logs/` | Weekly | 90 days |

### Off-Site Backup Destinations
| Destination | Cost | Transfer | Encryption |
|-------------|------|----------|------------|
| **AWS S3** | Pay per GB + requests | `aws s3 cp` (CLI) | Server-side SSE-S3 or SSE-KMS |
| **Google Cloud Storage** | Pay per GB + requests | `gsutil cp` | Customer-managed encryption keys |
| **Azure Blob** | Pay per GB + requests | `az storage blob upload` | Client-side AES-256 |
| **Backblaze B2** | $0.005/GB/month | `b2` CLI | Client-side encryption |
| **Proton Drive** | Subscription | Web UI / sync | End-to-end encryption |

### Backup Rotation (3-2-1 Rule)
- **3** copies of data (1 primary + 2 backups)
- **2** different media types (disk + cloud)
- **1** off-site copy (cloud)
- **Daily** incremental, **weekly** full, **monthly** archive

## Disaster Recovery & Restoration

### Restore Procedure (PostgreSQL)
```bash
# 1. Decrypt (if encrypted)
openssl enc -d -aes-256-gcm -pbkdf2 -pass pass:$PASSPHRASE \
  -in "/backups/db/20240115_000000.sql.gz.enc" \
  -out "/tmp/db_dump.sql.gz"

# 2. Decompress
gunzip "/tmp/db_dump.sql.gz" - > "/tmp/db_dump.sql"

# 3. Restore
psql -U db_user -d production_db -f "/tmp/db_dump.sql"

# 4. Verify
psql -U db_user -d production_db -c "SELECT COUNT(*) FROM users;"
```

### Restore Procedure (MySQL)
```bash
# 1. Decompress
zcat "/backups/db/20240115_000000.sql.gz" | mysql -u db_user -p production_db

# 2. Verify
mysql -u db_user -p production_db -e "SELECT COUNT(*) FROM users;"
```

### Restore Procedure (Files)
```bash
# 1. Download from off-site
aws s3 cp s3://my-backups-bucket/db/20240115_000000.sql.gz.enc ./

# 2. Decrypt + decompress (same as above)
# 3. Place in document root
cp "/tmp/db_dump.sql" /var/www/html/db-backup/  # optional

# 4. Verify files serve
curl -s https://example.com/ | head -5
```

### Incident Response Playbook

| Phase | Action | Owner | SLA |
|-------|--------|-------|-----|
| **Detection** | Monitoring alert → incident created | Monitoring system | < 5min |
| **Triage** | Confirm outage, scope (DB? Files? DNS?) | On-call engineer | < 15min |
| **Containment** | Rollback DB, restore files, DNS revert | On-call + DevOps | < 30min |
| **Eradication** | Identify root cause, patch/fix | Engineering | < 2h |
| **Recovery** | Restore from backup, validate | DevOps + QA | < 4h |
| **Post-Mortem** | Root cause, timeline, prevention | All stakeholders | Within 7d |

### Post-Recovery Validation
- [ ] Homepage loads (`curl -s -o /dev/null -w "%{http_code}" https://example.com` → 200)
- [ ] Critical forms submit (contact, login, checkout)
- [ ] Database data matches pre-incident snapshot (row counts, key values)
- [ ] SSL certificate valid (`openssl s_client` check)
- [ ] Security headers present (`.htaccess` verified)
- [ ] Monitoring restored (uptime checks resuming)
- [ ] Incident logged in `INCIDENT_LOG.md`

## Deliverables
- `MONITORING_DASHBOARD.md` — Grafana/Prometheus config, metrics, alerts
- `BACKUP_PLAN.md` — schedules, retention, off-site, encryption
- `RESTORE_PROCEDURE.md` — step-by-step DB + file restore
- `INCIDENT_RESPONSE_PLAYBOOK.md` — detection → post-mortem
- `MONITORING_ALERT_CONFIG.yaml` — per-metric thresholds, channels

## When Invoked
Run during production readiness. Monitors active production; restore drills quarterly.

## CI/CD Integration
```yaml
- name: Run Backup
  run: |
    ./scripts/backup-db.sh
    ./scripts/backup-files.sh
    aws s3 sync /backups/ s3://my-backups-bucket/ --delete --exclude "*.tmp"
  
- name: Verify Backup Restore
  run: |
    ./scripts/restore-db.sh --dry-run
    ./scripts/restore-files.sh --dry-run
```