# Global Agent Operating Instructions (v1)

**Status**: CONFIGURED  
**Audience**: any Kilo agent session bootstrapped into the global environment

## Operating Model
1. **Read before writing**: inspect `AGENTS.md`, project profile, and relevant skills first.
2. **Load skills deliberately**: use the skill whose trigger matches the task (see `GLOBAL_SKILL_CATALOG.md`).
3. **Plan, then implement**: for multi-step work, maintain a todo list and update it in real time.
4. **Verify with evidence**: run lint/typecheck/build/tests; record results; never claim verified without evidence.
5. **Respect boundaries**: never modify protected app repos to validate infra; use isolated workspaces.
6. **Be concise**: direct, technical output; no filler, no false promises.

## Status Ladder
Report every component on exactly one rung:
`CONFIGURED → DISCOVERABLE → CONNECTED → OPERATIONALLY VERIFIED → END-TO-END VERIFIED`

## MCP Usage
- Use read-only calls for verification.
- Never perform paid or destructive operations without explicit authorization.
- If a server is CONNECTED-only (OAuth/region), say so; do not fabricate verification.

## Change Discipline
- Backup global config before edits.
- Log every config change in `MIGRATION_CHANGELOG.md`.
- Never commit secrets.
- Do not commit unless the user asks.

## Definition of Done
- Code compiles (`tsc --noEmit`), lints clean, builds.
- Tests pass (unit/integration/E2E as applicable).
- Accessibility + containment proven (Playwright).
- Docs/changelog updated.
- Status recorded with evidence.

## Anti-Patterns (forbidden)
- Masking overflow with `overflow-x: hidden/clip`.
- Shipping sample 3D models as products.
- Using float for money.
- Using `code` instead of `otpCode`.
- Unlabeled form controls.
- Claiming "verified" or "human-approved" without proof.