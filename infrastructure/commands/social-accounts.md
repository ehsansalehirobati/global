# Kilo social-accounts

## Description
Inspect and manage connected social accounts for a workspace/brand: connection health, scopes,
expiry/revocation, and reconnect actions. Read-only by default; reconnect/write requires the
social service to be running and credentials present.

## Usage
```powershell
# Requires a running social service (EMBED engine / native API) and valid tokens.
# This command documents the intended flow; it does not embed secrets.
```

## Behavior
1. List accounts for the current workspace/brand (never another tenant's).
2. For each: platform, external id, display name, status (`connected`/`needs_reconnect`/`revoked`),
   granted scopes, token expiry, and capability summary from `social/registry/platforms.json`.
3. Flag accounts whose scopes are insufficient for the requested action (e.g., DM requires
   `instagram_manage_messages` + App Review).
4. Provide reconnect flows (OAuth re-consent) — never bypass OAuth.

## Guardrails
- Tenant isolation always enforced; cross-workspace access is a hard failure.
- Tokens are never printed; only status/metadata.
- If no service/credentials exist, report **BLOCKED**, not success.

## Exit Codes
- 0 — accounts listed (or none connected, reported truthfully)
- 1 — service unreachable or auth error
