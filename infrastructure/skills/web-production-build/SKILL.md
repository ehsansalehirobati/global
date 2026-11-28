---
name: web-production-build
description: Production build engineering — TypeScript compilation (tsc --noEmit), bundling (Vite/Next.js/React Scripts), code splitting, minification, asset optimization, source map control, and deploy-artifact verification for web applications.
---

# Web Production Build

**Scope**: Universal — reproducible, auditable production builds for any web project.

## Build Pipeline Architecture

### 1. TypeScript Compilation
```bash
# Phase 1: Type-check (fail fast)
npx tsc --noEmit  # strict mode, zero errors

# Phase 2: Development build (fast)
vite build --mode development  # source maps, no minification

# Phase 3: Production build (auditable)
vite build --mode production  # minified, optimized
```

### 2. Build Commands Per Framework

| Framework | Build Command | Key Config |
|-----------|--------------|------------|
| **Vite + React/TS** | `vite build --mode production` | `vite.config.ts`: `minify: 'esbuild'`, `esbuild.minify: true` |
| **Next.js** | `next build` | `next-config.js`: `reactStrictMode: true`, `swcMinify: true` |
| **Create React App** | `npm run build` | `react-scripts` (eject recommended → migrate to Vite) |
| **Astro** | `astro build` | `astro.config.mjs`: `target: 'static'` |
| **SvelteKit** | `svelte kit build` | `kit.config.js`: `paths: { assets: '/_assets/' }` |

### 3. Production Optimization Levers

#### Vite Production Config
```typescript
export default defineConfig({
  mode: 'production',
  minify: 'esbuild',  // or 'terser' for source-map compatible
  esbuild: {
    minify: true,
    keepNames: false,  // obfuscate
    drop: ['console', 'debugger'],  // remove in prod
  },
  rollupOptions: {
    output: {
      manualChunks: {
        vendor: ['react', 'react-dom'],
        ui: ['@mui/material', '@emotion/react'],
        utils: ['lodash', 'dayjs'],
      },
    },
  },
  assetsInclude: ['**/*.{json,svg,ico}'],
  define: {
    'process.env.NODE_ENV': JSON.stringify('production'),
    'process.env.VITE_API_URL': JSON.stringify(process.env.VITE_API_URL),
  },
});
```

#### Next.js Production Config
```javascript
/** @type {import('next').NextConfig} */
module.exports = {
  reactStrictMode: true,
  swcMinify: true,
  // Image optimization
  images: {
    domains: ['example.com'],
    remotePatterns: [],
    // Device groups for srcsets
    deviceGroups: [
      { label: 'tablet', patterns: ['768', '1024'] },
      { label: 'mobile', patterns: ['320', '375', '414'] }
    ]
  },
  // Compress HTML
  compressHtml: true,
};
```

#### CRA Ejection → Vite Migration Path
1. `npx react-scripts eject` — extract configs
2. Create `vite.config.ts` with equivalent settings
3. Update `package.json` scripts: `build`, `start`
4. Install `vite`, `@vitejs/plugin-react`, remove `react-scripts`
5. Run `npm run build` — verify outputs

#### Vite Build Output Artifacts
- `dist/` — minified assets (JS, CSS, assets)
- `dist/assets/` — content-hashed files (`app.abc123.js`, `styles.def456.css`)
- `dist/index.html` — HTML with injected hashes
- `dist/assets/manifest.json` — precache manifest (PWA)
- `sourcemaps/` — optional, `vite build --mode production --sourcemap`

### 4. Asset Optimization

#### CSS Minification
- `esbuild` removes unused CSS (tree-shaking within bundle)
- `postcss` with `cssnano` for additional optimization
- `@apply` in Tailwind purged classes

#### Image Optimization (Build-Time)
- WebP/AVIF conversion via `sharp` or Vite plugin
- `srcset` + `sizes` already in HTML from design tokens
- SVGO/Prewitt for SVG optimization

#### Font Optimization
- `fontsub-sets` or `pyftsubset` to create subset WOFF2
- Preconnect in HTML for font origins

### 5. Source Map Control

#### Production Source Maps: When + Why
| Scenario | Decision | Rationale |
|----------|----------|-----------|
| Sentry error tracking | ✅ Keep | Map stack traces to source |
| Customer-facing support | ❌ Omit | Protect IP, reduce bundle |
| Internal tools | ✅ Conditional | `production:sourcemaps` script |

#### Source Map Strategies
- **Hidden**: `hide-source-map` + `source-map-explorer` for analysis only
- **Linked**: `vite-plugin-static-host` serves maps at `/sourcemaps/`
- **Embedded**: Only for small projects, inline in HTML

### 6. Build Verification (Post-Build)

#### Asset Integrity
```bash
# Verify hashes match expected
npx hard-hash-validator dist/
# Or custom script:
node -e "
const fs = require('fs');
const crypto = require('crypto');
fs.readdirSync('dist/assets').forEach(f => {
  const hash = crypto.createHash('sha256').update(
    fs.readFileSync(`dist/assets/${f}`)
  ).digest('hex').substring(0, 8);
  if (f.startsWith(`app.${hash}`) === false) {
    console.error('HASH MISMATCH:', f);
  }
});
"
```

#### Bundle Analysis
```bash
# Vite bundle analysis
npx vite-bundle-analyzer dist/

# Report: opens interactive window at http://127.0.0.1:9876
```

#### Critical Path HTML
- `index.html` has `<link rel="preload" as="style" href="...">` for critical CSS
- `<script type="module">` at bottom (deferred)
- No inline scripts > 10KB (move to separate file)

### 6. Environment-Specific Builds

| Environment | Build Command | Output | Notes |
|-------------|--------------|--------|-------|
| Development | `vite build --mode development` | `dist-dev/` | Source maps, unminified |
| Staging | `vite build --mode production` | `dist-staging/` | Same as prod, different CDN |
| Production | `vite build --mode production` | `dist/` | Minified, optimized |
| CI Preview | `vite build --mode staging` | `dist-pr-preview/` | Per-PR deployment |

## Deliverables
- `BUILD_CONFIG.md` — Vite/Next config per environment
- `BUILD_SCRIPT.md` — exact commands, flags, rationale
- `PRODUCTION_ARTIFACTS.md` — dist/ contents, hash table
- `SOURCE_MAP_POLICY.md` — when maps are kept/omitted
- `BUNDLE_ANALYSIS_REPORT.md` — critical chokepoints, optimization targets

## When Invoked
Run on every deploy. Verification gates: `tsc --noEmit` PASS, bundle analysis within budgets, source map policy honored.

## CI/CD Integration
```yaml
- name: Build Production Artifacts
  run: npm run build --if-present
  
- name: Verify Build
  run: |
    npx tsc --noEmit
    npx vite-bundle-analyzer dist/ --mode none
    node verify-build.js  # custom hash validation
```