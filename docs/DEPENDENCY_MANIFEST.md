# Dependency Manifest — Global Kilo Environment

Canonical machine-readable source: `manifests/dependencies.json` (loaded by
`bootstrap/bootstrap.ps1`). Profiles: `manifests/profiles.json`.

Status of every dependency below was checked on the source machine
(Windows 11, PowerShell 5.1, 2026-11-28).

---

## 1. Required (core execution)

| Tool | Min version | Install (Windows) | Status on source PC |
|------|-------------|-------------------|---------------------|
| Git | 2.30.0 | `winget install Git.Git` | VERIFIED — 2.53.0.windows.1 |
| Node.js | 18.x | `winget install OpenJS.NodeJS.LTS` | VERIFIED |
| npm | 9.x | bundled with Node | VERIFIED |
| PowerShell | 5.1 | built into Windows | VERIFIED — 5.1.22621 |

The installer does **not** silently install system tools. `install-global.ps1` reports
missing tools and prints the install command. Administrator approval is required before any
system-wide install; none is performed automatically.

## 2. Required for optional capabilities

| Tool | Purpose | Install (Windows) | Status on source PC |
|------|---------|-------------------|---------------------|
| Python | MCP servers (OpenKatana), scripts | `winget install Python.Python.3.12` | VERIFIED (3.14) |
| Docker | Container workflows | Docker Desktop | VERIFIED |
| Playwright | Browser MCP / QA (`npx playwright install`) | `npm i -g playwright` then `npx playwright install` | via npx (pinned `@playwright/mcp@0.0.38`) |
| BrowserSkill (`bsk`) | Real-browser automation CLI | manual download to `%USERPROFILE%\.local\bin` | VERIFIED on source (detected via `.local\bin`) |

## 3. Project-specific tools

| Tool | Purpose | Install | Status |
|------|---------|---------|--------|
| PHP | Laravel/PHP hosting | `winget install PHP.PHP` | OPTIONAL-MISSING on source |
| Composer | PHP deps | `composer.org` | OPTIONAL-MISSING on source |
| SSH / SFTP | cPanel deployment | built into Windows (`ssh`, `scp`) | available via Windows OpenSSH |

## 4. MCP servers (declared in `kilo.jsonc`, not installed by the installer)

| Server | Type | Requirement |
|--------|------|-------------|
| inssist | local (`npx -y @inssist/mcp`) | Node + INSSIST browser pairing |
| computer-use | local exe under `.config\kilo\mcp-servers` | release binary present on machine |
| playwright | local (`npx @playwright/mcp@0.0.38 --extension`) | Node + Playwright |
| openkatana | local venv python | Python + OpenKatana folder under `.config\kilo\mcp-servers` |
| hostinger | remote (`https://mcp.hostinger.com`) | OAuth login (per machine) |

> The MCP **binaries/venvs** under `.config\kilo\mcp-servers\` are large, machine-local
> artifacts and are **not** vendored in the repo. The installer registers their config
> entries with dynamic paths; you must place the actual server folders on each machine
> (or reinstall them) for those servers to start.

## 5. Not transferred (per-machine credentials)

API keys, access tokens, passwords, browser cookies/sessions, OAuth sessions.
Configure these through the Kilo UI / provider settings / `gh auth` after install.
`verify-global.ps1` reports them as **BLOCKED** until configured.
