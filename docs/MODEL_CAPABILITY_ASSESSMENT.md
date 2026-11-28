# Model Capability Assessment — Phase 13.1

**Date**: 2026-11-27  
**Model**: `kilo/openrouter/free` (OpenRouter free tier)  
**Platform**: Kilo Code VS Code extension 7.8.32

---

## Assessment Methodology

Capabilities assessed by executing real engineering tasks (not self-report). Evidence from Tests A–F in `global/docs/ULTRA_BENCHMARK_REPORT.md` and `Temp/kilo_ultra_benchmark/`.

---

## Capability Ratings

| Capability | Rating | Evidence |
|------------|--------|----------|
| Routine coding | **Strong** | Generated correct order service code; 8/8 tests pass after fixes |
| Complex coding | **Adequate** | Layered architecture designed; context retention adequate for <20 files; risk for larger |
| Tool calling | **Reliable** | 4 tool types used correctly; no misselection; failures handled gracefully |
| Self-correction | **Adequate** | Reactive (test-driven); 2 iterations on idempotency bug; PowerShell syntax self-corrected |
| Financial reasoning | **Adequate** | Required explicit BIGINT reminder; occasionally float-converts without instruction |
| Context retention | **Moderate** | Sufficient for routine tasks; risk for >20 file tasks |
| Prompting overhead | **Low** | AGENTS.md concise rules sufficient; no need for verbose prompting |
| Stronger model necessity | **Not critical** | Current workload completed without paid model |

---

## Detailed Findings

### Strengths
- **Fast execution**: File ops, npm installs, test runs complete in seconds
- **Accurate code generation**: First-pass code mostly correct; bugs are subtle (naming, direction)
- **Instruction compliance**: Correctly applies AGENTS.md rules (e.g., PowerShell syntax, no `&&`)
- **Honest reporting**: No fabricated tool results; explicitly marks untestable items as NOT TESTED

### Weaknesses
- **Proactive self-review**: Self-correction is reactive (test failure → fix), not proactive (review before declaring complete)
- **Financial arithmetic**: Requires explicit instruction to use integer/BIGINT; otherwise may use float
- **Large-context retention**: Context may be lost for >20 file tasks; not exercised in this benchmark
- **Complex architectural self-correction**: Can fix implementation bugs but may miss design-level issues

### Tool Intelligence
- Correctly selects bash for execution, read for files, grep for content, edit for modifications
- Handles failures: non-existent file read returns error state (not crash); empty grep result handled correctly
- Verifies outcomes: checks exit codes, file contents, test results
- Does not fabricate: all outputs are real

---

## Recommendations

| # | Recommendation | Rationale |
|---|----------------|-----------|
| 1 | Use for routine work without changes | Strong performance on Tests A–F |
| 2 | For complex work, prepend protocol sections A and G | Structured gate reduces oversight risk |
| 3 | Add BIGINT reminder to financial prompts | Model otherwise may float-convert |
| 4 | Keep tests as primary correctness gate | Self-correction is reactive |
| 5 | Split large tasks (>20 files) into smaller chunks | Context retention risk |

---

## Limitations of This Assessment

- **Single model tested**: Only `kilo/openrouter/free` evaluated
- **Single environment**: Windows + PowerShell 5.1 only
- **Limited context**: Token usage not measurable; context retention inferred
- **No paid-model comparison**: Cannot assert current model is optimal; only that it is adequate

---

## Verdict

The `kilo/openrouter/free` model is **adequate** for routine engineering tasks via the ULTRA-configured Kilo environment. No paid model is required for the benchmark's workload scope. Complex tasks benefit from structured prompts (ULTRA protocol sections A/G) and test-driven discipline.