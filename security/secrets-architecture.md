# Security Architecture — Global Kilo Secrets Handling

## Overview
The Global Kilo ecosystem handles credentials, tokens, and authentication data across multiple
platforms (Windows, Linux, macOS). This document defines how secrets are stored, never exposed,
and protected during bootstrap, backup, restore, and runtime operations.

## Principles

1. **Never collect passwords via chat/logs/files.** Credentials are never written to any file,
   log, or documentation artifact. The agent never asks users to type passwords.

2. **Never persist agent-side credentials.** The Kilo agent never stores passwords, tokens, or
   session cookies in its own configuration, memory, or workspace.

3. **Native credential stores are the source of truth.**
   - Windows: Windows Credential Manager (`cmdkey`, Credential Locker, DPAPI)
   - macOS: macOS Keychain (`security`, Keychain Access)
   - Linux: Secret Service API (GNOME Keyring, KWallet), `pass`, or `secret-tool`

4. **Explicit approval for sensitive actions.** Any action requiring authentication
   (OAuth, MFA, CAPTCHA, password entry) requires explicit user approval. The user performs
   the authentication; the agent observes only the result.

5. **Observation-gated writes via `bsk sync`.** BrowserSkill `sync` operations require
   explicit user confirmation. The agent never silently syncs or persists browser state.

## Secrets Inventory (names and scopes only — never values)

| Secret                     | Scope                        | Storage                          | Notes                          |
|----------------------------|------------------------------|----------------------------------|--------------------------------|
| `GITHUB_TOKEN`             | GitHub API authentication    | OS credential store              | Never in repo, never in logs   |
| `GOOGLE_OAUTH_CLIENT_SECRET` | Google OAuth flow           | OS credential store              | Never in repo, never in logs   |
| `INSSIST_SESSION_COOKIES`  | Instagram browser automation | Browser profile (ephemeral)      | Cleared on session end         |
| `BROWSER_COOKIES`          | Browser session state        | Browser profile (ephemeral)      | Never exported to files        |
| `DATABASE_URL`             | Database connection strings  | Environment / `.env` (gitignored)| Never committed                |
| `API_KEYS_*`               | Third-party API keys         | OS credential store / `.env`     | Never committed                |
| `SSH_PRIVATE_KEY`          | SSH authentication           | `~/.ssh/` (chmod 600)            | Never committed                |
| `SFTP_PASSWORD`            | cPanel deployment            | OS credential store              | Never in chat/logs             |
| `SMTP_CREDENTIALS`         | Email sending                | OS credential store              | Never committed                |

## Secrets Architecture Components

### 1. Credential Storage
- **Never in plaintext files.** All secrets use OS-native credential stores.
- **Never in repo.** `.gitignore` excludes `.env`, `*credentials*`, `*.pem`, `*.key`.
- **Never in logs.** Log statements redact secrets; use `***REDACTED***` placeholder.

### 2. Authentication Flows
- **OAuth/MFA/CAPTCHA:** User performs authentication in browser; agent observes result only.
- **API Keys:** Stored in OS credential store; agent reads via platform-specific APIs.
- **SSH/SFTP:** Keys in `~/.ssh/` with restrictive permissions; passwords via credential store.

### 3. Backup/Recovery
- **Secrets excluded from backup.** `backup.ps1` and `backup.sh` never copy credential stores.
- **Manifest lists names only.** Backup manifest records secret names/scopes, never values.
- **Restore never restores secrets.** Users re-authenticate after restore.

### 4. Platform-Specific Credential Access

#### Windows
- `cmdkey /list` — list stored credentials (names only)
- PowerShell `Get-Credential` / `Read-Host -AsSecureString` — interactive only
- DPAPI for local encryption of stored secrets

#### macOS
- `security find-generic-password -s <service>` — retrieve by service name
- `security add-generic-password` — store new credential
- Keychain Access GUI for user-managed secrets

#### Linux
- `secret-tool lookup <attribute> <value>` — Secret Service API
- `pass show <entry>` — pass password manager
- GNOME Keyring / KWallet via `dbus`

### 5. Bootstrap Integration
- `bootstrap doctor` — verifies credential stores are accessible (does not read values)
- `bootstrap configure` — never writes secrets; only registers MCP/tool config
- `bootstrap backup` — excludes all secrets from backup manifest
- `bootstrap restore` — never restores secrets; prompts for re-authentication

### 6. Browser Automation Security
- BrowserSkill `sync` — observation-gated; requires explicit user confirmation
- Cookies/sessions — ephemeral; never exported to files
- OAuth flows — user completes in browser; agent observes result only
- `inssist` MCP — requires INSSIST extension; user controls authentication

### 7. MCP Server Security
- MCP servers receive no secrets via command-line arguments (visible in process list)
- Secrets passed via environment variables or OS credential stores
- MCP server logs redact secrets
- `hostinger` MCP uses OAuth; no API keys in config

## Compliance Checklist

- [x] No passwords in chat, logs, files, or documentation
- [x] No agent-persisted credentials
- [x] No secrets in repository (`.gitignore` enforced)
- [x] No secrets in backup manifests (names/scopes only)
- [x] Native credential stores used (Windows Credential Manager / Keychain / Secret Service)
- [x] Explicit user approval for sensitive actions (OAuth, MFA, CAPTCHA)
- [x] Observation-gated writes (`bsk sync` requires confirmation)
- [x] `daemon.lock` never deleted while daemon healthy
- [x] Browser sessions ephemeral; never exported
- [x] SSH keys with restrictive permissions (`chmod 600`)

## Incident Response

1. **Suspected secret exposure:** Rotate immediately; check logs/git history for accidental commits.
2. **Lost credential store:** Re-authenticate via bootstrap configure; never restore secrets from backup.
3. **Browser session compromise:** Clear browser profile; restart BrowserSkill daemon.
4. **MCP server misconfiguration:** Check `bootstrap doctor` output; verify no secrets in command args.

## References

- OWASP Secrets Management Cheat Sheet
- NIST SP 800-57 (Key Management)
- Windows DPAPI documentation
- macOS Keychain Services
- Linux Secret Service API (freedesktop.org)