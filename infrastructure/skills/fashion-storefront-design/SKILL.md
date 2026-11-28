---
name: fashion-storefront-design
description: Premium storefront design system — editorial layouts, high-conversion product pages, responsive navigation, cart drawer, wishlist, wishlist, SEO, Three.js product visualization, mobile-first.
---

# Fashion Storefront Design

**Scope**: Design and build the premium men's fashion frontend — visual directions, layout system, components, interactions, mobile shopping, cart drawer, wishlist.

## Activation Conditions
- Building storefront pages
- Component library selection (shadcn/ui vs Radix vs MUI)
- Layout (hero, grid, list, editorial)
- Navigation, filters, cart drawer, wishlist
- Product gallery with zoom / 3D
- Mobile shopping UX

## Expertise
UI/UX Creative Director, Senior Frontend Engineer, Accessibility Engineer.

## Visual Directions (choose one per brand)
- Premium Minimal: clean whitespace, serif/sans, neutral palette
- Luxury Editorial: editorial grids, large imagery, high contrast
- Contemporary Streetwear: bold, dynamic, dark mode
- Smart Casual: warm, lifestyle, approachable
- Classic Menswear: traditional, heritage, earth tones
- Sport & Lifestyle: energetic, performance, bright

## Design System Requirements
- Typography: Vazirmatn (Persian) + system-ui Latin + JetBrains Mono (financial)
- Color: obsidian (#101713) surface, bronze (#a7834a) accent, light text (#f5f3ed)
- Spacing: Tailwind 4px grid
- Breakpoints: 360, 390, 430, 768, 1024, 1280, 1440, 1920

## Mandatory Components
- Responsive navigation (mobile drawer, mega menu)
- Product grid/list with filters (size, color, price, brand, fit, season)
- Product gallery (thumbnails, zoom, alt images)
- Size + color selectors (swatches, never text-only)
- Cart drawer (side panel, persistent)
- Wishlist (heart button, sync to account)
- Quick view modal
- Outfit suggestions (complete the look)
- Campaign landing pages

## Accessibility
- Semantic HTML (main, nav, section, article, h1-h6)
- `<label htmlFor>` on all inputs
- Focus visible states
- Color contrast WCAG AA (4.5:1)
- Reduced motion support
- Skip to content link

## Mobile Performance
- Image lazy loading + WebP
- Font preload (Vazirmatn)
- Bundle split: Three.js vendor chunk
- Target: LCP < 2.5s, CLS < 0.1, INP < 200ms

## Testing
- Visual regression (Playwright screenshots, 8 viewports)
- Accessibility audit (axe-core / Lighthouse)
- Performance (Lighthouse CI)
- Cart flow E2E

## License & Security
- shadcn/ui + Radix: MIT.
- GSAP: review commercial use (free tier).
- No overflow-x: hidden on body/html.