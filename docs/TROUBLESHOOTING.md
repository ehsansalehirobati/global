# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\Reports\TROUBLESHOOTING.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Troubleshooting â€” Fashion Commerce Lab

## Dev Server Not Serving

**Symptom**: `ERR_CONNECTION_REFUSED` on Playwright `page.goto`.

**Fix**:
- Server must be running (background process or `npm run dev`).
- Port conflicts: main MiniRoyal site may occupy 5173; use `npx vite --port 5180 --strictPort`.
- Verify: `Get-NetTCPConnection -LocalPort 5180`.

## React Infinite Loop / Blank Page

**Symptom**: `Maximum update depth exceeded` in console; `#root` empty.

**Fix**: Cart `getSnapshot` caching (`cart.ts` `cachedState` invalidation). Re-run Playwright after saving file.

## Vite Port Selection

**Fix**: Pass `--port` and `--strictPort` flags explicitly.

## Playwright `getByText` Strict Mode Violation

**Symptom**: `getByText('Wool Overcoat')` resolves to 2 elements (product name `<h3>` + description `<div>`).

**Fix**: Use `getByRole('heading', { name: ... })` for product names.

## Vitest + Playwright conflict

**Symptom**: `npx vitest run` fails on `tests/lab.spec.ts` (Playwright's `test` not valid in vitest).

**Fix**: vitest config includes only `src/**/*.test.ts`; ensure not importing Playwright specs.

## Currency Formatting

**Symptom**: `formatPrice` returns Persian digits.

**Fix**: `formatPrice` uses `toLocaleString("en-US", { useGrouping: false })` â†’ ASCII digits + ` Ø±ÛŒØ§Ù„`.

## Unit Test Failure: formatPrice

**Fix**: Apply the ASCII formatting fix above.

## Unit Test Failure: cart inventory cap

**Fix**: `addToCart` caps at `variant.inventoryAvailable` and rejects overflow; clear cart before test.

## Vite Dev Cache

**Fix**: Remove `node_modules/.vite` then restart `npm run dev`.

---

# Portable Installation — Troubleshooting (Global Kilo)

Scope: installing this environment on another Windows PC with `install-global.ps1`.

## "bootstrap.ps1 not found"

**Cause**: script run outside the repository, or a partial copy.
**Fix**: run from inside the `global` folder, or pass `-RepoUrl <url>` so the installer clones it.

## "git clone failed" / repository not clonable

**Cause**: the repo has no remote configured yet.
**Fix**: publish first (`git add -A; git commit; git remote add origin <url>; git push -u origin master`),
or use the folder-copy transfer method (no remote needed).

## Skills not installed / count too low

**Cause**: `infrastructure/skills/` missing from the copied folder.
**Fix**: copy the whole repo; then re-run `install-global.ps1`. Verify with `verify-global.ps1`
(expect 114 skills).

## Existing AGENTS.md was not overwritten

**By design.** Non-destructive install writes the repo copy to `AGENTS.global.md` when your
`AGENTS.md` differs. Merge manually; your original is untouched.

## Existing kilo.jsonc kept / MCP servers not added

**By design.** On an existing machine only *missing* MCP servers are added; existing entries
are never overwritten. Delete the specific entry to let the installer re-add it, or add it
manually.

## `verify-global.ps1` shows `tool:bsk OPTIONAL-MISSING`

`bsk` is optional and lives in `%USERPROFILE%\.local\bin`. It is genuinely absent on that
machine; install it manually if you need BrowserSkill. It does not fail verification.

## `verify-global.ps1` shows `credentials BLOCKED`

Expected. API keys, OAuth and browser sessions are per-machine and intentionally not
transferred. Configure them, then re-verify (the credential row is informational).

## MCP servers fail to start after install

The large `mcp-servers/` folders are not vendored. The config paths are registered, but you
must place/reinstall the actual server folders under `%USERPROFILE%\.config\kilo\mcp-servers\`.

## Linux / macOS

`install-global.sh` is provided but **NOT VERIFIED** (never executed on those OSes). Treat any
result as unvalidated until confirmed on a real Linux/macOS host.

