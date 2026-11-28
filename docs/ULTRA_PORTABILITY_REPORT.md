# ULTRA Portability Report

**Date**: 2026-11-26  
**Target Platforms**: Windows 11 Pro (verified), macOS (blocked), Linux/WSL2 (blocked)

---

## Platform Validation Matrix

| Platform | Bootstrap Script | ULTRA Sync | Status | Evidence |
|----------|-----------------|------------|--------|----------|
| **Windows 11 Pro** | `bootstrap.ps1` | ✅ Cmd-Configure sync | **PASS** | ULTRA command + skill + AGENTS.md all present |
| **macOS** | `bootstrap.sh` + `macos.sh` | Shell-agnostic copy logic | **BLOCKED** | No macOS environment; logic unverified |
| **Linux (Ubuntu/WSL2)** | `bootstrap.sh` + `linux.sh` | Shell-agnostic copy logic | **BLOCKED** | WSL2 has only `docker-desktop` distro; `bash.exe` non-functional |

---

## Windows Validation Evidence

**Execution**:
```powershell
bootstrap.ps1 status -Verbose
# Output:
#   ULTRA command: installed
#   ULTRA skill: installed
#   Global AGENTS.md ULTRA rules: loaded
```

**File Verification**:
- `C:\Users\lenovop50\.config\kilo\command\ultra.md` — ✅ 420+ lines
- `C:\Users\lenovop50\.config\kilo\skills\ultra-engineering\SKILL.md` — ✅ full protocol A–H
- `C:\Users\lenovop50\.config\kilo\AGENTS.md` — ✅ contains "## /ultra" section

**Idempotency**:
```
Run 1: ULTRA command already present: C:\Users\...\command\ultra.md
Run 2: ULTRA command already present: C:\Users\...\command\ultra.md
```

---

## macOS Validation (BLOCKED)

**Reason**: No macOS environment available in this workspace.

**Expected Behavior** (unverified):
- `bootstrap.sh` invokes `Cmd-Configure` equivalent with `cp` commands
- `macos.sh` handles macOS-specific paths (`$HOME/Library/Application Support/kilo/`)
- ULTRA artifacts would be copied via same template pattern as other artifacts

**To Validate**:
```bash
# On macOS:
./bootstrap/bootstrap.sh status --verbose
./bootstrap/macos.sh configure --dry-run
```

---

## Linux/WSL2 Validation (BLOCKED)

**Reason**: WSL2 installation has only `docker-desktop` distro; `bash.exe` (Git Bash) is available but WSL2 is non-functional for shell scripts.

**Expected Behavior** (unverified):
- `bootstrap.sh` invokes shell-based configure
- `linux.sh` handles Linux-specific paths
- ULTRA artifacts copied via `cp` from canonical templates

**To Validate**:
```bash
# In functional Linux/WSL2:
./bootstrap/bootstrap.sh status --verbose
./bootstrap/linux.sh configure --dry-run
```

---

## Portability Design

### Canonical Sources (Git-tracked)
```
global/
  infrastructure/
    commands/ultra.md                    # /ultra command
    skills/ultra-engineering/SKILL.md    # Full protocol
  config-templates/
    AGENTS.md                            # Global instructions template
    kilo.jsonc.template                  # Config template
  bootstrap/
    bootstrap.ps1                        # Windows bootstrap
    bootstrap.sh                         # Shell bootstrap
```

### User Config (Per-platform paths)
| Platform | Config Path |
|----------|-------------|
| Windows | `%USERPROFILE%\.config\kilo\` |
| macOS | `~/.config/kilo/` or `~/Library/Application Support/kilo/` |
| Linux | `~/.config/kilo/` |

### ULTRA Sync Logic
All platforms use the same pattern:
1. Check if template exists in Global repo
2. Check if destination exists in user config
3. If template exists and destination missing → copy
4. If template exists and destination exists → skip (idempotent)
5. If template missing → warn

---

## Known Portability Gaps

1. **Shell scripts untested**: `bootstrap.sh`, `macos.sh`, `linux.sh` all have ULTRA sync blocks but have not been executed on their target platforms
2. **Path differences**: macOS may use `~/Library/` instead of `~/.config/`; `paths.sh` should handle this but unverified
3. **No CI/CD**: No automated testing pipeline for cross-platform ULTRA sync

---

## Recommendation

| Action | Priority |
|--------|----------|
| Validate macOS/Linux when environments available | HIGH |
| Add ULTRA sync test to CI pipeline | MEDIUM |
| Document macOS path differences in paths.sh | LOW |
| Create containerized Linux test environment | LOW |

---

**Portability Status**: **PARTIAL** — Windows verified; macOS/Linux implementation present but unverified due to environment constraints.