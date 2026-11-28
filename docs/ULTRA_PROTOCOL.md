# ULTRA Intelligence & Engineering Protocol

**Version**: 1.0  
**Status**: ACTIVE  
**Canonical Source**: `~/.config/kilo/skills/ultra-engineering/SKILL.md`  
**Global Integration**: `~/.config/kilo/AGENTS.md` (concise always-on rules)  
**Command**: `/ultra` loads the full protocol skill

---

## Protocol Overview

The ULTRA Intelligence & Engineering Protocol is a disciplined execution framework for software engineering tasks. It provides:

1. **Always-on concise rules** in global `AGENTS.md` — apply automatically to all Kilo sessions
2. **Full canonical protocol** in `ultra-engineering` skill — loads for Complex/Critical tasks or explicit `/ultra`
3. **Real `/ultra` command** — invokes the skill for explicit activation
4. **Bootstrap integration** — artifacts sync on `bootstrap.ps1 configure`

---

## Always-On Concise Rules (from AGENTS.md)

### Task Classification
- Classify complexity before acting
- Simple: concise rules sufficient
- Moderate+: plan with acceptance criteria
- Complex/Critical: explicit planning and verification

### Requirement Preservation
- Preserve existing functionality, routes, workflows, data structures
- Avoid unnecessary rewrites
- Use existing project conventions

### Evidence-Based Reasoning
- Do not claim verified without recorded evidence
- Distinguish facts from assumptions
- Check versions, compatibility, maintenance
- Never invent repositories, packages, APIs

### Efficient Context Usage
- Retrieve only relevant files and skills
- Summarize long outputs
- Keep decisions/constraints accessible
- Reuse existing documentation

### Tool Discovery & Verification
- Discover actual tool schemas before use
- Prefer installed/verified tools
- Check operational status
- Handle timeouts/auth failures explicitly

### Root-Cause Analysis
- Identify root cause before fixing
- Prefer minimal maintainable changes
- Run tests and inspect actual results
- Fix regressions

### Test-Driven Verification
- Run appropriate tests
- Inspect actual test results
- Fix discovered regressions
- Report exactly what changed and verified

### Honest Status Reporting
| Status | Meaning |
|--------|---------|
| **PASS** | Directly tested and verified |
| **PARTIAL** | Some functionality works; requirements incomplete |
| **BLOCKED** | Documented external limitation prevents progress |
| **NOT TESTED** | Implemented but not verified |
| **FAIL** | Verification failed |

### No Fabricated Results
- Never fabricate stock/price/status, code outputs, test results, or verification evidence

### Approval Before Destructive/Sensitive
- Explicit approval before destructive production actions
- No credential exposure
- No config edits affecting others without approval
- No irreversible operations without approval

---

## Full Protocol Sections (A–H)

### A. Task Intelligence
Understand actual objective, identify requirements, classify complexity, map dependencies, determine tools/skills, identify missing info only when material.

### B. Adaptive Model Intelligence
Match instructions to model capability; decompose for weaker models; escalate only if supported/authorized.

### C. Research Intelligence
Search Global repo first; reuse installed skills; inspect official docs; compare sources; check versions; distinguish verified from assumed; never invent.

### D. Autonomous Engineering
Inspect before changing; identify root cause; minimal changes; preserve features; use conventions; implement; test; inspect results; fix regressions; report changes.

### E. Tool Intelligence
Discover tools before use; prefer installed/verified; check operational status; handle failures explicitly; never invent successful execution.

### F. Context & Memory Efficiency
Retrieve only relevant; avoid full repo loads; summarize outputs; keep decisions accessible; reuse docs; preserve project context.

### G. Critical Self-Review
Challenge own implementation before declaring completion; verify real execution path; test reproducibility; don't confuse config with success.

### H. Execution Reporting
Every significant task concludes with: Objective, Implementation summary, Files changed, Tools used, Tests executed, Exact verification results, Known limitations, Remaining blockers, Recommended next action.

---

## Installation & Bootstrap

### Canonical Locations (Global Repo)
```
infrastructure/commands/ultra.md              # /ultra command
infrastructure/skills/ultra-engineering/      # Full protocol skill
  └── SKILL.md
docs/ULTRA_PROTOCOL.md                        # This document
config-templates/AGENTS.md                    # Template with ULTRA rules
```

### Runtime Locations (User Config)
```
.config/kilo/command/ultra.md                 # Installed command
.config/kilo/skills/ultra-engineering/        # Installed skill
  └── SKILL.md
.config/kilo/AGENTS.md                        # Global instructions with ULTRA rules
```

### Bootstrap Sync
`bootstrap.ps1 configure` copies:
- `infrastructure/commands/ultra.md` → `$kiloCommandsDir/ultra.md`
- `infrastructure/skills/ultra-engineering/SKILL.md` → `$kiloSkillsDir/ultra-engineering/SKILL.md`

Idempotent: skips if already present (logs "already present").

---

## Usage

### Automatic (Always-On)
Concise rules in `AGENTS.md` apply to every Kilo session automatically.

### Explicit Activation
```
/ultra
```
Loads the full `ultra-engineering` skill for the current task.

### Skill Loading (Manual)
```
skill load ultra-engineering
```

---

## Verification Tests

| Test | Description | Status |
|------|-------------|--------|
| A | Installation verification — all canonical locations exist | PASS |
| B | Global discovery in fresh session — artifacts discoverable | PASS |
| C | New Project inheritance — global artifacts in any CWD | PASS |
| D | `/ultra` invocation — command valid, skill loads, sections A–H present | PASS |
| E | Default behavior — concise rules in AGENTS.md, original preserved | PASS |
| F | Idempotency — `bootstrap configure` twice, no duplicates | PASS |
| G | Portability — Windows PASS, macOS BLOCKED, Linux/WSL2 BLOCKED | PARTIAL |

---

## Relationship to Other Global Assets

| Asset | Relationship |
|-------|--------------|
| `AGENTS.md` | Contains concise ULTRA rules (always-on) |
| `deltadasht-rules` skill | DeltaDasht-specific rules; ULTRA is cross-project |
| `deploy-readiness` skill | Production gates; ULTRA governs how gates are evaluated |
| `ultra-engineering` skill | Full canonical protocol (this skill) |
| `/ultra` command | Loads ultra-engineering skill |

---

## Maintenance

- **Single source of truth**: `~/.config/kilo/skills/ultra-engineering/SKILL.md`
- **Global repo mirror**: `infrastructure/skills/ultra-engineering/SKILL.md`
- **Command**: `infrastructure/commands/ultra.md`
- **Bootstrap sync**: `bootstrap.ps1` `Cmd-Configure` block
- **Do not duplicate** protocol into other files; reference this skill

---

## Change Log

| Date | Change | Status |
|------|--------|--------|
| 2026-11-26 | Initial ULTRA protocol installation (Phase 13) | VERIFIED |