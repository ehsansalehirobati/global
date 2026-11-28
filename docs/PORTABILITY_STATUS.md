# Portability Status — Global Kilo Environment

**Date:** 2026-11-28
**Scope:** Can this environment be transferred and installed on another Windows PC
without rebuilding skills/commands/profiles/ULTRA/AGENTS?

Status vocabulary: **VERIFIED** (directly executed and observed) ·
**IMPLEMENTED-NOT-VERIFIED** (written, not executed) · **BLOCKED** (external prerequisite) ·
**NOT TESTED** (not attempted).

---

## Summary

| Area | Status | Evidence |
|------|--------|----------|
| Skills vendored in repo | VERIFIED | 114 skill dirs / 129 files in `infrastructure/skills/` (matches live `~/.config/kilo/skills`) |
| Commands vendored in repo | VERIFIED | 20 files in `infrastructure/commands/` (identical set to live `command/`) |
| AGENTS.md portable copy | VERIFIED | `config-templates/AGENTS.md` SHA256 identical to live global AGENTS.md |
| Full config template | VERIFIED | `config-templates/kilo.full.jsonc.template` (15,036 B), resolves to valid JSON, no hardcoded user path |
| Bootstrap installs skills/commands/AGENTS/config | VERIFIED | `bootstrap.ps1` `Cmd-Configure` extended; parse OK; exercised by test |
| Simulated fresh-machine install (isolated profile) | **VERIFIED** | `tests/portability-test.ps1` → **17/17 PASS, 0 FAIL** |
| Idempotent re-run | VERIFIED | second run: `added=0`, skills unchanged 114→114, exit 0 |
| Non-destructive AGENTS.md | VERIFIED | custom content preserved; `AGENTS.global.md` written; original untouched |
| verify-global report on installed profile | VERIFIED | 17 checks, 0 failed, exit 0 |
| Hardcoded paths in scripts | FIXED | `validate-environment.ps1` now uses `$PSScriptRoot`; repo template has 0 hardcoded user paths |
| Install on a **second physical** Windows PC | **NOT TESTED** | no second machine available; simulated isolated-profile install used instead |
| Install on a machine **with** Kilo already installed | VERIFIED (simulated) | second install run over existing fake profile; add-only, non-destructive |
| Install on a machine **without** Kilo | VERIFIED (simulated) | first run starts from empty `.config\kilo` |
| Clone-from-remote flow | IMPLEMENTED-NOT-VERIFIED / BLOCKED | **repo has no git remote**; cannot `git clone` until a remote is added & pushed |
| Linux / macOS installer | IMPLEMENTED-NOT-VERIFIED | `install-global.sh` authored, `bash -n` passes, never run on real Linux/macOS |
| Credentials (API keys/OAuth/cookies) | BLOCKED by design | must be configured per machine; reported BLOCKED by verifier |

**Bottom line:** A full environment reproduction by the real installer was proven in an
isolated fresh user profile on Windows (17/17 checks). The remaining gaps are external:
(a) no git remote yet for clone-based transfer, and (b) no second physical machine to test
on. Linux/macOS remain unverified.

---

## What the fresh-install test proved

Command:
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\portability-test.ps1
```

Result: **17 PASSED / 0 FAILED**. Installed into an isolated fake profile
(`%TEMP%\kilo-portability-test\fake-user`) and asserted:

- installer exit 0
- `.config\kilo` created from nothing
- 114 skills installed (vendored=114)
- 20 commands installed (vendored=20)
- `AGENTS.md` installed
- `kilo.jsonc` valid JSON with `provider` section and 5 MCP servers
  (inssist, computer-use, playwright, openkatana, hostinger)
- `ultra.md` command and `ultra-engineering/SKILL.md` present
- second run idempotent (skills 114→114, exit 0)
- custom `AGENTS.md` preserved; `AGENTS.global.md` produced
- `verify-global.ps1` exit 0 (17 checks, 0 failed)

Report artifact: `%TEMP%\kilo-portability-test\report\portability-report.json`.

---

## Known limitations / honest caveats

1. **No git remote.** `git remote -v` is empty; content is uncommitted. Clone-based install
   is documented but cannot be executed until the repo is published (see the guide).
2. **No second physical PC.** "Fresh machine" was simulated with an isolated user profile on
   the same host. This is a real installation run, but not a different physical box.
3. **MCP server binaries are not vendored.** Config entries are registered with dynamic
   paths; the large `mcp-servers/` folders must be re-provisioned per machine.
4. **Linux/macOS untested.** `install-global.sh` passed `bash -n` only.
5. **Credentials are intentionally excluded** and required per machine.
