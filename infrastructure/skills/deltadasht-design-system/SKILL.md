---
name: deltadasht-design-system
description: DeltaDasht production design & engineering constitution — domain authenticity, design system tokens, Persian-first typography, spatial 3D & motion, responsive engineering, accessibility, production frontend practices.
---

# DeltaDasht Design & Engineering Constitution

**Scope**: All frontend / UI work in the `deltadashtnew` project and any DeltaDasht-family agriculture machinery web app.
**Ground truth**: `deltadashtnew/GEMINI_BUILD_DESIGN_SKILLS.md` + `deltadashtnew/docs/design/ELITE_DESIGN_SKILLS_FINAL_UPGRADE.md`.

## 1. Core design philosophy (UI/UX Pro Max & visual restraint)
- Domain authenticity over generic templates. DeltaDasht is an industrial agriculture machinery manufacturer (heavy orchard sprayers, conservation soil-tillage machinery, tractor-mounted implements) in Isfahan, Iran. Every visual decision must reinforce metallurgical precision, hydraulic power, field authority, and commercial B2B trust.
- **Reject**: generic SaaS gradients, neon cyberpunk glows, decorative sci-fi HUDs (`// SYS_LOG`, `// SYS_READY`), fake radar coordinates, unverified marketing claims.
- Alternating atmospheric rhythm: dark architectural stages (`#101713` obsidian / `#17221C` forest-slate) for spatial 3D machinery inspection stages; warm alabaster editorial surfaces (`#F2F0E9` / `#FFFFFF`) for high-density catalog comparison, consultation forms, proforma invoicing.
- **Zero unrelated 3D placeholders**: never load `Duck.glb`, `BoxAnimated.glb`, `CesiumMilkTruck.glb` or any Khronos sample model as a product. Only category-authentic DeltaDasht CAD assemblies (Turboliner 2000L, Cyclotiller 300, Mounted Sprayer, Fertilizer Spreader) or verified DeltaDasht `.glb` uploads.

## 2. Design system tokens & typography
| Semantic token | Hex | Purpose |
|---|---|---|
| `--color-surface-obsidian` | `#101713` | Primary deep architectural stage background |
| `--color-surface-forest-slate` | `#17221C` | Elevated dark card & telemetry ledger |
| `--color-surface-alabaster` | `#F2F0E9` | Warm alabaster editorial background |
| `--color-surface-card-light` | `#FFFFFF` | Specification & form card surface |
| `--color-accent-bronze` | `#A7834A` | Machined industrial bronze primary accent |
| `--color-accent-brass-bright` | `#D4B27A` | Brass highlight on dark surfaces |
| `--color-accent-bronze-deep` | `#7A5B2B` | WCAG AA bronze text/badge on light |
| `--color-text-light-primary` | `#F5F3ED` | Primary text on dark (15.4:1) |
| `--color-text-light-secondary` | `#C8D5CE` | Secondary body on dark (11.2:1) |
| `--color-text-dark-primary` | `#18201B` | Primary text on light (13.8:1) |
| `--color-text-dark-secondary` | `#425248` | Secondary body on light (7.4:1) |

Typography:
- Persian/Arabic stack: `'Vazirmatn', system-ui, -apple-system, sans-serif`
- Latin/technical stack: `'Plus Jakarta Sans', 'Inter', sans-serif`
- Monospace telemetry/financial: `'JetBrains Mono', monospace` + `font-variant-numeric: tabular-nums`
- Persian headings `h1`–`h4`: `line-height: 1.28–1.42`, `letter-spacing: 0` (never positive Latin tracking on connected Persian script)
- Persian body: `line-height: 1.85`
- Model codes (`DD-TR2000`), phone numbers, ISO standards, coordinates: `dir="ltr"`

## 3. Spatial 3D & motion principles
- Three.js engineering inspection with studio-calibrated lighting: `RoomEnvironment` IBL + 3-point key/rim/sunlight rig + soft contact shadows.
- Interaction: Subsystem Focus Presets (Full Assembly, Turbofan & Nozzles, Bertolini Pump & PTO, Exploded CAD View), Wireframe CAD toggle, Zoom, Reset, 360° Orbit.
- HUD controls docked at top/bottom edges of the 3D stage — never occlude the central machinery silhouette.
- Motion: `THREE.MathUtils.damp` exponential damping + `cubic-bezier(0.16, 1, 0.3, 1)` transitions.
- Detect `prefers-reduced-motion: reduce` and software WebGL renderers; adapt particle counts and frame pacing for stability.
- Reject full-page WebGL scroll-jacking, heavy post-processing bloom shaders, decorative sci-fi HUD telemetry.

## 4. Responsive engineering & production practices
- Verify layout across `360px`, `390px`, `430px`, `768px`, `1024px`, `1280px`, `1440px`, `1920px`.
- **Never** mask layout overflow with `overflow-x: hidden` on `<body>`. Prove natural containment: `document.documentElement.scrollWidth <= document.documentElement.clientWidth`.
- Minimum `44px × 44px` (`h-11` / `min-h-12`) touch target for primary interactive controls.
- Keyboard-accessible "Skip to Main Content" link (`#main-content`).
- Bind every `<label htmlFor="...">` to `<input id="...">`, `<select id="...">`, `<textarea id="...">`.
- Visible `:focus-visible` outlines (`#D4B27A`).
- Code-split heavy authenticated portals (`AdminPortal`, `CustomerPortal`) and modals via `React.lazy` + `Suspense`.
- Separate `three` into dedicated cacheable vendor chunks (`manualChunks` `vendor-three`).
- `loading="lazy"` + `decoding="async"` on below-the-fold imagery.

## When invoked
Apply these rules to any UI change. Verify no unrelated 3D models, no `overflow-x: hidden` on body, all labels bound, touch targets ≥44px, Persian heading/line-height rules respected, and 3D HUD controls docked away from the machinery silhouette.
