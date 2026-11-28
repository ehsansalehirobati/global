---
name: persian-rtl
description: Persian/Arabic RTL typography and layout rules for DeltaDasht — Vazirmatn stack, line-height, letter-spacing, dir="ltr" on codes/numbers.
---

# Persian RTL Typography Rules

**Scope**: All RTL (`fa`, `ar`) pages and Persian/Arabic text in DeltaDasht frontend.

## Font stacks
- Persian/Arabic: `'Vazirmatn', system-ui, -apple-system, sans-serif`
- Latin/technical: `'Plus Jakarta Sans', 'Inter', sans-serif`
- Monospace telemetry/financial: `'JetBrains Mono', monospace` + `font-variant-numeric: tabular-nums`

## Line-height & letter-spacing
- Persian headings `h1`–`h4`: `line-height: 1.28–1.42`, `letter-spacing: 0` (never apply positive Latin tracking to connected Persian script)
- Persian body text: `line-height: 1.85`

## Direction
- Model codes (`DD-TR2000`, `DD-CT300`), telephone numbers, ISO standards, coordinates: `dir="ltr"` even inside RTL pages.
- Apply `letter-spacing: 0 !important` on all `[dir="rtl"]` elements.

## When invoked
Audit any Persian/Arabic text block: correct Vazirmatn stack, heading line-height ≤1.42, body line-height 1.85, zero letter-spacing on RTL, numeric/codes `dir="ltr"`.
