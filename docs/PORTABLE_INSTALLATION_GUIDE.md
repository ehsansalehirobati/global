# Portable Installation Guide — Global Kilo Environment

Install the full Global Kilo environment on any Windows 10/11 PC without rebuilding
skills, commands, profiles, ULTRA or AGENTS rules. All path resolution is dynamic;
nothing is hardcoded to a specific user or drive.

---

## What you get

| Component | Source in repo | Installed to |
|-----------|----------------|--------------|
| Skills (114) | `infrastructure/skills/` | `%USERPROFILE%\.config\kilo\skills\` |
| Commands (20) | `infrastructure/commands/` | `%USERPROFILE%\.config\kilo\command\` |
| Global rules | `config-templates/AGENTS.md` | `%USERPROFILE%\.config\kilo\AGENTS.md` |
| Kilo config | `config-templates/kilo.full.jsonc.template` | `%USERPROFILE%\.config\kilo\kilo.jsonc` |
| ULTRA | `infrastructure/commands/ultra.md` + `infrastructure/skills/ultra-engineering/` | command + skill dirs |
| Project profiles | `project-profiles/` | discovery reference (no copy) |

The installer is **non-destructive**: it never deletes existing config, skills, commands
or AGENTS.md. Missing items are added. If your existing `AGENTS.md` differs, the repo copy
is written to `AGENTS.global.md` for manual merge — the original is untouched.

---

## Option A — Copy the folder (no Git remote needed)

This is the simplest transfer and works today.

1. On the source PC, copy the whole `global` folder (or zip it) to the new PC, e.g. to
   `%USERPROFILE%\Documents\GitHub\global`.
   - The folder must contain `bootstrap\`, `infrastructure\skills\`,
     `infrastructure\commands\`, and `config-templates\`.
2. On the new PC, open **PowerShell** and run:

   ```powershell
   cd "$env:USERPROFILE\Documents\GitHub\global"
   powershell -NoProfile -ExecutionPolicy Bypass -File .\install-global.ps1
   ```

3. The installer checks Windows/PowerShell/Git, reports tool status, installs all
   components, then runs `verify-global.ps1`.

## Option B — Clone from a Git remote

Requires the repository to have a remote that the new PC can reach.

1. Install Git if missing: `winget install Git.Git`
2. Then either:

   ```powershell
   git clone <GLOBAL_REPOSITORY_URL> "$env:USERPROFILE\Documents\GitHub\global"
   cd "$env:USERPROFILE\Documents\GitHub\global"
   powershell -NoProfile -ExecutionPolicy Bypass -File .\install-global.ps1
   ```

   or let the installer clone for you (single-file bootstrap):

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\install-global.ps1 -RepoUrl <GLOBAL_REPOSITORY_URL>
   ```

> **Private repo / authentication:** use SSH (`git@github.com:you/global.git`) with a key,
> or the GitHub CLI (`gh auth login`) and HTTPS. Never place tokens in the URL or scripts.

> **Current repo state note:** this repository has **no remote configured** yet. To enable
> Option B, add one and push (see "Publishing the repository" below).

---

## Publishing the repository (one-time, on the source PC)

Nothing is committed yet (a single `Initial commit` exists and files are untracked).
To make the environment cloneable:

```powershell
cd "$env:USERPROFILE\Documents\GitHub\global"
git add -A
git commit -m "Package portable Global Kilo environment"
git remote add origin <GLOBAL_REPOSITORY_URL>
git push -u origin master
```

No secrets are included (config sources contain no keys/tokens; credentials are configured
per machine afterwards — see below). Do not commit `~/.config/kilo/kilo.jsonc` backups or
`.kilo/agent-manager.json` (UI state; already ignored).

---

## After installation — credentials (manual, per machine)

These are intentionally **not** transferred:

- API keys / provider auth — set through Kilo Code UI / `gh auth` / provider settings.
- Hostinger MCP — OAuth login through the client.
- Browser sessions / cookies — log in again in the browser.

`verify-global.ps1` reports credentials as **BLOCKED** until you configure them.

---

## Verify an installation

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\verify-global.ps1
```

Each component prints `VERIFIED`, `NOT VERIFIED`, `OPTIONAL-MISSING` or `BLOCKED`.
Exit code is non-zero if any required check fails.

Run the isolated install test (does not touch your real profile):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\portability-test.ps1
```

---

## Linux / macOS

`install-global.sh` mirrors the Windows installer (clone/install) but is **NOT VERIFIED** —
it has not been run on a real Linux or macOS machine. Treat results as unvalidated.

```bash
./install-global.sh
# or
./install-global.sh --repo-url <GLOBAL_REPOSITORY_URL>
```

---

## Installer options (Windows)

| Flag | Meaning |
|------|---------|
| `-Profile <name>` | `core-agent`, `web-development`, `php-laravel`, `browser-automation`, `cpanel-deployment`, `full-environment` (default) |
| `-RepoUrl <url>` | Clone from a remote if the repo is not present locally |
| `-InstallDir <path>` | Target clone directory (default `%USERPROFILE%\Documents\GitHub\global`) |
| `-DryRun` | Print the plan, change nothing |
| `-NonInteractive` | Never prompt |
| `-SkipVerify` | Skip the automatic verification pass |
