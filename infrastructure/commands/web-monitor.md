# Kilo web-monitor

## Description
Set up uptime monitoring, synthetic transaction testing, and alerting for a production website. Configures UptimeRobot/Pingdom + self-hosted Playwright synthetic journey + Prometheus/Grafana dashboard.

## Usage
```powershell
# From the project root (or provide target URL):
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\web-monitor.ps1" -Url "https://example.com" -SlackWebhook "https://hooks.slack.com/services/XXX/XXX/XXX"
```

## Behavior
1. Configure external uptime monitoring: add target to UptimeRobot (free) or Pingdom (3-free tier).
2. Set check interval: 5min (UptimeRobot) or 1min (Pingdom/Better Uptime).
3. Create synthetic Playwright journey (`monitor-signup.ts` pattern): navigate, fill form, submit, verify success URL.
4. Schedule GitHub Actions workflow (`0 * * * *` = hourly) to run the synthetic journey.
5. On failure: post to Slack webhook with screenshot (base64), URL, HTTP status.
6. Configure Prometheus metrics endpoint: expose `/health/ready` and `/health/live` on the app.
7. Set up Grafana dashboard panels: LCP, CLS, INP (RUM), HTTP request duration, error rate, CPU/memory.
8. Set alert thresholds: 5xx rate > 1% → Slack, uptime < 99.9% monthly → PagerDuty/SMS.
9. Write `monitoring-config.yaml` with: monitor URLs, intervals, alert channels, Prometheus exporter config.

## Exit Codes
- 0 — monitoring fully configured
- 1 — Slack webhook invalid, alerts disabled
- 2 — Playwright journey setup failed
- 3 — Prometheus config export failed