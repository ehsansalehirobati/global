# Kilo repo-discover

## Description
Scan the project tree for repositories and catalog their types (frontend, backend, fullstack,
3d-visualization, docs, etc.) against the global project-profile inventory.

## Usage
```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\repo-discover.ps1"
```

## Behavior
1. Runs `git rev-parse --show-toplevel` to confirm a git repo.
2. Reads `package.json` scripts and deps to classify: `vite`/`next`/`nuxt` → frontend; `nest`/`express`/`fastify` → backend; both → fullstack.
3. Checks for Prisma schema → database-backed.
4. Checks for Three.js / GLB assets → 3D.
5. Writes a `repo-catalog.json` in the project root with fields: `type`, `classifiers`, `infra`, `status`.
6. Updates `MIGRATION_CHANGELOG.md` with a discovery entry.

## Exit Codes
- 0 — catalog written
- 1 — not a git repo