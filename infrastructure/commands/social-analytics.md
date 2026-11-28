# Kilo social-analytics

## Description
Report social performance using only metrics each platform API exposes, clearly labelling
estimated/unavailable values. Read-only. Never fabricates numbers.

## Usage
```powershell
# Intended flow (requires analytics scopes per platform + running service).
```

## Behavior
1. Pull metrics per connected account from the platform analytics APIs that expose them
   (e.g., IG insights, FB Page insights, YouTube Analytics, Threads insights, Pinterest analytics).
2. Compute followers growth, reach/impressions, engagement rate, views/watch time, CTR where
   available, best posting times, and content ranking.
3. Mark each metric with `source` and `estimated`/`unavailable` flags.
4. Compare platforms and campaigns; export CSV/Excel/PDF (only real fields).

## Guardrails
- Do not invent metrics or infer hidden ones.
- If a platform does not expose a metric (e.g., Mastodon/Bluesky analytics), state unavailable.
- Respect rate limits; cache snapshots.

## Exit Codes
- 0 — report produced with real metrics and explicit gaps
- 1 — service/auth error
- 2 — blocked (missing analytics scopes/credentials)
