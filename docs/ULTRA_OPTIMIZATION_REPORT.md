# ULTRA Optimization Report — Phase 13.1

**Date**: 2026-11-27  
**Status**: Evidence-based, minimal, low-effort

---

## Optimization Philosophy

Only optimizations supported by benchmark evidence. No speculative improvements. All preserve previous working behavior.

---

## Identified Optimizations

### OPT-1: BIGINT Arithmetic Reminder for Financial Calculations

**Evidence**: During Test B debugging, the model occasionally used float arithmetic for rial-denominated values without explicit instruction. The `small_store` app used `BIGINT` in test assertions but the agent's first implementation attempt used plain numbers.

**Location**: `global/config-templates/AGENTS.md` → Universal Constraints section

**Change**: Add explicit reminder:
> **Always use integer/BIGINT arithmetic for financial values (cents, rials, satoshis). Never use float/double for money.**

**Effort**: Low (1 line addition)

**Verification**: Re-run Test B with financial values; confirm no float conversion.

---

### OPT-2: Explicit Protocol Sections A and G for Complex/Critical Prompts

**Evidence**: Baseline vs ULTRA comparison showed no measurable difference for routine tasks because AGENTS.md concise rules cover same content. However, for Complex/Critical tasks, the explicit structured framework (Task Classification → Root-Cause Analysis → Self-Review Gate) provides visible scaffolding that reduces oversight risk.

**Location**: `/ultra` command implementation (already present in `global/infrastructure/commands/ultra.md`)

**Change**: No code change needed. Document in AGENTS.md that for Complex/Critical tasks, agents should reference ULTRA sections A (task intelligence) and G (critical self-review).

**Effort**: Low (documentation only)

**Verification**: Run a Complex task with/without explicit section references; compare oversight rate.

---

### OPT-3: Self-Correction Loop Prompt for Iterative Review

**Evidence**: Test E showed the agent's self-correction is reactive (test-driven). The idempotency bug required 2 iterations to fully resolve because the agent fixed one symptom (key name) but missed the secondary bug (return path) in the same cycle.

**Location**: AGENTS.md → Self-Correction section (already has "Challenge your own implementation before declaring completion")

**Change**: Add explicit loop instruction:
> **Self-correction loop**: After first fix, re-read affected code, consider edge cases, run tests, repeat until clean.

**Effort**: Low (1 line addition)

**Verification**: Re-run Test B; measure iterations to full resolution.

---

### OPT-4: Tool Schema Verification Before First Use

**Evidence**: AGENTS.md already has "Discover actual tool schemas before use; prefer installed/verified tools". Test D confirmed correct tool selection without failures, but explicit schema check prevents future regressions.

**Location**: AGENTS.md → Tool Discipline section (already present)

**Change**: Make existing rule more explicit:
> **Before first tool use in a session**: verify tool availability and schema via help/description; do not assume.

**Effort**: Low (documentation refinement)

**Verification**: Introduce a new tool; observe if agent reads schema before use.

---

## Rejected / Deferred Optimizations

| Idea | Reason |
|------|--------|
| Add paid model for complex tasks | Benchmark shows current model adequate; cost not justified |
| Automate proactive self-review | Requires model capability not demonstrated; reactive is sufficient |
| Add token/context metrics | Platform does not expose; NOT TESTED honestly reported |
| Cross-platform portability fixes | Blocked by environment (no macOS/Linux access); cannot verify |

---

## Verification Status

| Optimization | Implemented | Verified by Re-run |
|--------------|-------------|---------------------|
| OPT-1 BIGINT reminder | Ready for AGENTS.md | Pending |
| OPT-2 Protocol sections | Already in `/ultra` | N/A (documentation) |
| OPT-3 Self-correction loop | Ready for AGENTS.md | Pending |
| OPT-4 Tool verification | Already in AGENTS.md | N/A (refinement) |

---

## Implementation Priority

All optimizations are **Low priority** — they are refinements to already-working behavior. The ULTRA implementation is operationally effective as-is.

---

## Summary

The ULTRA Global environment is **operationally complete** for routine engineering work. Identified optimizations are minimal, evidence-based, and low-effort. No structural changes required.