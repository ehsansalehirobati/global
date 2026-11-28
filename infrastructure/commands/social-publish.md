# Kilo social-publish

## Description
Draft, schedule and publish approved content across connected platforms with media validation,
idempotency and duplicate prevention. Public posts require approval by default.

## Usage
```powershell
# Intended flow (requires running social service + connected accounts + credentials).
```

## Behavior
1. Resolve workspace/brand; confirm account health and required scopes.
2. Create per-platform variants; validate media against platform limits
   (size/ratio/duration) from `social/registry/platforms.json`.
3. Route to approval queue unless the workspace autonomy level explicitly allows auto-publish
   for an allow-listed low-risk workflow.
4. On publish: use `idempotency_key = hash(account+variant+slot)`; call the provider adapter or
   the embedded engine; record a `publish_attempt`.
5. Poll real status; retry transient errors with exponential backoff + jitter; dead-letter
   permanent errors; never duplicate.
6. Record an audit event per action.

## Guardrails
- `publish ≠ DM`; do not attempt messaging from a publish path.
- No scraping or unofficial endpoints; official APIs only.
- Never report "published" without the provider's post id / status.
- Respect rate limits and platform terms.

## Exit Codes
- 0 — all target variants published or scheduled, with real statuses
- 1 — partial/total failure (report per-platform results)
- 2 — blocked (missing credentials/approval/service)
