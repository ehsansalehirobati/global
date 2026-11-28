# Global Coding Standards (v1)

**Status**: CONFIGURED

## TypeScript / JavaScript
- `strict: true`; no implicit `any`.
- Prefer `const`; no `var`.
- Explicit return types on exported functions.
- No non-null assertion (`!`) without a comment justifying it.
- Prefer `unknown` over `any` at boundaries; validate with schemas.
- Files: kebab-case. Types: PascalCase. Functions/vars: camelCase.

## React / UI
- Function components + hooks only.
- Keys are stable IDs, never array index.
- No inline anonymous handlers in hot lists without memoization.
- Accessibility first: semantic elements, labeled controls, focus-visible.

## CSS
- No `overflow-x: hidden/clip` on body/html.
- Mobile-first media queries.
- Use design tokens; no hardcoded brand colors.
- Logical properties for RTL (`margin-inline`, `padding-inline`).

## Node / Backend
- Validate every external input at the boundary.
- Money as integer minor units (BIGINT).
- Idempotency keys on mutating financial endpoints.
- Structured logging; no secrets.

## Persistence (Prisma)
- Explicit types matching DB types (`BigInt` for money).
- Migrations reviewed before apply.
- No destructive migration without backup.

## Tests
- Unit: pure logic.
- Integration: contract-critical paths.
- E2E (Playwright): user journeys + containment + a11y.
- Every financial state transition has an idempotency test.

## Git
- Conventional commits (`feat:`, `fix:`, `docs:`, `chore:`).
- Never commit secrets or `node_modules`.
- Do not force-push shared branches.