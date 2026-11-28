---
name: frontend-design-engineering
description: Professional frontend design system and engineering — responsive layouts, design tokens, component library, RTL/LTR, accessibility, performance budgets, and cross-browser compatibility for modern web applications.
---

# Frontend Design Engineering

**Scope**: Universal — design systems and frontend implementation for any web project.

## Design System Foundations

### 1. Design Tokens (Platform-Agnostic)
```json
{
  "color": { "primary": "#1a1a2e", "secondary": "#16213e", "accent": "#e94560", "background": "#ffffff", "surface": "#f8f9fa", "text": "#1a1a2e", "text-muted": "#6c757d", "border": "#dee2e6", "error": "#dc3545", "success": "#28a745", "warning": "#ffc107", "info": "#17a2b8" },
  "spacing": { "xs": "4px", "sm": "8px", "md": "16px", "lg": "24px", "xl": "32px", "2xl": "48px" },
  "typography": { "font-family": { "sans": "Inter, system-ui, sans-serif", "mono": "JetBrains Mono, monospace", "arabic": "Vazirmatn, system-ui, sans-serif" }, "font-size": { "xs": "0.75rem", "sm": "0.875rem", "base": "1rem", "lg": "1.125rem", "xl": "1.25rem", "2xl": "1.5rem", "3xl": "1.875rem", "4xl": "2.25rem" }, "font-weight": { "normal": 400, "medium": 500, "semibold": 600, "bold": 700 }, "line-height": { "tight": 1.25, "normal": 1.5, "relaxed": 1.75 } },
  "border-radius": { "none": "0", "sm": "4px", "md": "8px", "lg": "12px", "xl": "16px", "full": "9999px" },
  "shadows": { "sm": "0 1px 2px rgba(0,0,0,0.05)", "md": "0 4px 6px rgba(0,0,0,0.07)", "lg": "0 10px 15px rgba(0,0,0,0.1)", "xl": "0 20px 25px rgba(0,0,0,0.15)" },
  "breakpoints": { "sm": "640px", "md": "768px", "lg": "1024px", "xl": "1280px", "2xl": "1536px" },
  "z-index": { "dropdown": 100, "sticky": 200, "fixed": 300, "modal-backdrop": 400, "modal": 500, "popover": 600, "tooltip": 700 }
}
```

### 2. RTL/LTR Support
- CSS logical properties (`margin-inline-start`, `padding-inline-end`)
- `dir` attribute on `<html>` with `[dir="rtl"]` selectors
- RTL-aware components (sidebar, breadcrumbs, pagination, icons)
- Font fallback: `Vazirmatn` for Persian/Arabic, `Inter` for Latin

### 3. Component Library (Core Set)
| Component | Variants | States | Accessibility |
|-----------|----------|--------|---------------|
| Button | primary, secondary, outline, ghost, destructive | default, hover, focus, active, disabled, loading | `aria-disabled`, `aria-busy` |
| Input | text, email, password, number, search, tel, url | default, focus, error, disabled, readonly | `label htmlFor`, `aria-describedby`, `aria-invalid` |
| Select | single, multiple, searchable | default, focus, error, disabled | `label htmlFor`, `role="listbox"` |
| Table | striped, bordered, hoverable, sortable, paginated | default, loading, empty, error | `scope="col"`, `aria-sort`, keyboard nav |
| Modal | default, confirmation, form, fullscreen | open, closing, closed | `role="dialog"`, `aria-modal`, focus trap |
| Dropdown | menu, select, combobox | open, closed, loading | `aria-expanded`, `aria-controls`, keyboard nav |
| Tabs | line, enclosed, soft | active, inactive, disabled | `role="tablist"`, `aria-selected`, keyboard nav |
| Breadcrumb | default, with separators | default | `aria-label="Breadcrumb"`, `aria-current="page"` |
| Pagination | numbers, prev/next, first/last | default, active, disabled, ellipsis | `aria-label="Pagination"`, `aria-current="page"` |
| Alert | info, success, warning, error, dismissible | default, dismissing | `role="alert"`, `aria-live="polite"` |

## Performance Engineering
- **Critical CSS**: Inline above-the-fold, defer rest
- **Font Loading**: `preload` + `font-display: swap`, subset fonts
- **Image Optimization**: WebP/AVIF, responsive `srcset`, lazy loading, blur placeholders
- **Code Splitting**: Route-level + component-level (`React.lazy`, dynamic `import()`)
- **Bundle Analysis**: `webpack-bundle-analyzer` / `vite-bundle-analyzer`
- **Budgets**: JS < 170KB gzipped, CSS < 50KB gzipped, Total < 500KB

## Accessibility (WCAG 2.1 AA)
- Semantic HTML5 (`main`, `nav`, `aside`, `section`, `article`)
- Focus management (visible focus, skip links, focus trap in modals)
- Color contrast ratios (4.5:1 normal, 3:1 large)
- ARIA only when native HTML insufficient
- Reduced motion (`prefers-reduced-motion: reduce`)
- Screen reader testing (NVDA, VoiceOver)

## Cross-Browser Compatibility
- Targets: Last 2 Chrome/Firefox/Safari/Edge, Safari iOS, Chrome Android
- Polyfills via `core-js` / `browserslist`
- CSS fallbacks for modern features
- Feature detection over UA sniffing

## Deliverables
- `DESIGN_TOKENS.json` — source of truth
- `COMPONENT_LIBRARY/` — documented components with stories
- `STYLE_GUIDE.md` — usage guidelines
- `PERFORMANCE_BUDGET.md` — budgets + measurement
- `ACCESSIBILITY_AUDIT.md` — WCAG compliance report

## When Invoked
Run after architecture selection. Provides design tokens and components to all frontend implementations.