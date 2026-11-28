# Static Hosting Deployment Adapter

- **Host**: Static host (Netlify, Vercel static, Cloudflare Pages, S3+CloudFront, GitHub Pages, etc.)
- **Source**: Static build output (HTML/CSS/JS + assets)
- **Status**: REQUIRED_FOR_STATIC_SITES

## Capabilities
- Deploy static artifacts.
- CDN cache purge.

## Inputs
- Build command output directory.

## Outputs
- Static files.

## Validation
- Build → deploy → smoke test.

## Failure Modes & Recovery
- Build fail → fix build.
- Post-deploy 404 → SPA fallback config.

## Evidence
- `DEPLOYMENT_RUN_*.md`.

## Blocked Conditions
- Requires backend (if present) — not eligible for pure static.
