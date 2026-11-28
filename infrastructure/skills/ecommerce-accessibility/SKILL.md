---
name: ecommerce-accessibility
description: Accessibility engineering for fashion e-commerce — semantic HTML, label/input binding, focus states, color contrast, reduced motion, screen reader support, Persian RTL, keyboard navigation, WCAG AA.
---

# E-Commerce Accessibility

**Scope**: Ensuring fashion e-commerce storefront is accessible (WCAG AA) across all interactions.

## Activation Conditions
- Any UI component creation
- Form implementation
- Navigation implementation
- Modal / dialog implementation
- Color/contrast review

## Expertise
Accessibility Engineer, Frontend Engineer.

## Mandatory Controls
- [ ] Semantic HTML: main, nav, section, article, header, footer, h1-h6.
- [ ] `<label htmlFor>` bound to `<input id>`, `<select id>`, `<textarea id>`.
- [ ] Focus visible styles on all interactive elements.
- [ ] Color contrast WCAG AA (4.5:1 normal, 3:1 large).
- [ ] `prefers-reduced-motion` honored (animations off).
- [ ] Keyboard navigable (Tab order logical).
- [ ] Skip to content link.
- [ ] ARIA labels on icon-only buttons.
- [ ] Persian RTL: dir="rtl", lang="fa-IR", Vazirmatn; model codes/numbers dir="ltr".
- [ ] No `overflow-x: hidden/clip` on body/html.
- [ ] Natural containment: scrollWidth <= clientWidth.
- [ ] Alt text for all images (descriptive, non-spammy).
- [ ] Swatches use aria-pressed + visible selection state.
- [ ] Form errors announced (aria-live) + associated labels.
- [ ] Color not sole conveyor of meaning.
- [ ] Target size ≥ 44x44px touch targets.

## Testing
- axe-core / Lighthouse accessibility audit.
- Keyboard-only navigation flow (cart, checkout).
- Screen reader sanity (NVDA/VoiceOver).
- Persian RTL rendering check (8 viewports).
- Color contrast spot check.

## License & Security
- axe-core: MPL-2.0.
- No license blockers.

## Troubleshooting
- Focus trap in modal → restore focus on close.
- Swatch not keyboard navigable → use `<button>` not `<div>`.
- Contrast fail → adjust text/background ratio.