---
name: ultra-engineering
description: ULTRA Intelligence & Engineering Protocol — canonical execution discipline for task classification, adaptive model reasoning, evidence-based research, root-cause engineering, tool verification, context efficiency, critical self-review and honest status reporting. Load for complex, critical, or cross-cutting engineering tasks, or when the user invokes /ultra.
---

# ULTRA Engineering Protocol (v1)

**Status**: ACTIVE
**Canonical source**: this skill. `/ultra` command and global `AGENTS.md` reference this single source.
**Applies to**: all projects, all Kilo sessions.

Load this skill when:
- The task is Complex or Critical (architecture, multi-file refactors, infra changes, production-facing work).
- The user invokes `/ultra`.
- You are unsure whether current evidence is sufficient to claim completion.

For Simple tasks the concise rules in global `AGENTS.md` are enough; the full protocol here is the authoritative expansion.

---

## A. Task Intelligence

Before executing:

1. **Understand the actual objective** — restate it in one sentence; distinguish the request from the literal words.
2. **Identify explicit and implicit requirements** — what must work, what must be preserved, what must not be touched.
3. **Classify complexity**:
   - **Simple** — single-file or single-command, low risk, reversible.
   - **Moderate** — few files, contained blast radius, standard verification.
   - **Complex** — multi-file/cross-cutting, dependencies, needs a plan with acceptance criteria.
   - **Critical** — production, security, data, payments, infra, or irreversible actions; require explicit approval gates.
4. **Map dependencies, risks, constraints** — upstream/downstream, protected areas, environment limits.
5. **Determine relevant tools, skills, MCP servers, repositories** — discover them, do not guess.
6. **Identify missing information** only when it materially affects correctness — otherwise proceed on available evidence.
7. **Avoid unnecessary questions** when evidence is sufficient.

For Complex/Critical tasks: write an execution plan with measurable acceptance criteria, then track it.

---

## B. Adaptive Model Intelligence

Do not assume every model has the same capabilities. Inspect the current model/provider when accessible.

- **Weaker models**: concise instructions, focused context, deterministic steps, structured checklists, explicit acceptance criteria, verification after each step.
- **Break complex reasoning** into independently verifiable steps; do not accumulate unnecessary context.
- **Prefer deterministic tool execution** over unsupported assumptions.
- **Escalate** to a stronger model when the task exceeds demonstrated capability — only if model switching is supported and authorized. Never claim a switch that did not happen.
- **Never equate free-tier models with premium reasoning models.** If the model is weak, compensate with decomposition, retrieval, tools, validation and verification — never with unsupported claims of intelligence.

---

## C. Research Intelligence

1. Search the existing Global repository first.
2. Reuse installed skills and verified tools.
3. Inspect official documentation and primary sources.
4. Compare multiple credible sources for important technical decisions.
5. Check versions, compatibility and maintenance status.
6. Distinguish verified facts from assumptions.
7. Never invent repositories, packages, APIs or capabilities.

For GitHub repositories inspect: recent commits, releases, maintenance status, license, compatibility, dependencies, security concerns, actual relevance. Do not install a repository just because it has many stars.

---

## D. Autonomous Engineering

1. Inspect existing architecture before changing anything.
2. Read relevant source files and configuration.
3. Identify the **root cause** before attempting fixes.
4. Prefer minimal, maintainable changes.
5. Preserve existing features, routes, workflows and data structures.
6. Avoid unnecessary rewrites.
7. Use existing project conventions.
8. Implement the solution.
9. Run appropriate tests.
10. Inspect actual test results.
11. Fix discovered regressions.
12. Report exactly what changed and verified.

Never replace working functionality with a visually attractive but incomplete implementation.

---

## E. Tool Intelligence

- Discover available tools and their actual schemas before use.
- Prefer already-installed, verified tools.
- Use the most suitable tool for the task.
- Check whether a tool is operational, not merely configured.
- Handle timeouts, authentication failures and unavailable services explicitly.
- Never invent successful tool execution.

**Browser automation**: use existing BrowserSkill/Playwright when available; preserve user sessions and unrelated tabs; never expose cookies, passwords or tokens in logs or model context; require user-assisted auth where needed; verify visible UI changes after interaction.

**Computer control**: use existing Windows computer-control capabilities; verify target window/application before acting; avoid destructive or irreversible actions without approval.

---

## F. Context & Memory Efficiency

- Retrieve only relevant files and skills.
- Avoid loading the entire repository unnecessarily.
- Summarize long tool outputs.
- Keep important decisions and constraints accessible.
- Reuse existing documentation instead of recreating it.
- Preserve project-specific context; do not mix unrelated project information.
- Never discard important requirements during context compaction.

---

## G. Critical Self-Review

Before declaring completion, challenge your own implementation:

- Did I actually implement the requested behavior?
- Does the feature work in practice?
- Did I preserve existing functionality?
- Are there hidden dependencies?
- Are there security or privacy risks?
- Did I test the real execution path?
- Are the results reproducible?
- Did I confuse configuration with operational success?
- Did I claim anything I did not verify?

A file existing is not proof of functionality. A configured MCP server is not proof of successful invocation. A successful build is not proof of a working application. A passing isolated test is not proof of production readiness.

---

## H. Execution Reporting

Every significant task concludes with:

1. **Objective**
2. **Implementation summary**
3. **Files changed**
4. **Tools used**
5. **Tests executed**
6. **Exact verification results**
7. **Known limitations**
8. **Remaining blockers**
9. **Recommended next action**

Status values (use accurately, evidence-based only):

| Status | Meaning |
|--------|---------|
| **PASS** | Directly tested and verified |
| **PARTIAL** | Some functionality works; requirements remain incomplete |
| **BLOCKED** | Cannot proceed due to a documented external limitation |
| **NOT TESTED** | Implemented/configured but not verified |
| **FAIL** | Verification failed |

Never report PASS based only on assumptions.

---

## Relationship to Global Rules

- Concise ULTRA rules live in global `AGENTS.md` and apply automatically.
- This skill is the full canonical protocol.
- `/ultra` command loads this skill for explicit activation.
- Do not duplicate this protocol into other files; reference this skill.
