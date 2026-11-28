---
name: web-accessibility-engineering
description: Comprehensive web accessibility — WCAG 2.1/2.2 AA/AAA compliance, assistive technology testing, semantic HTML, ARIA patterns, keyboard navigation, focus management, color contrast, reduced motion, screen reader validation, and accessibility automation for inclusive web applications.
---

# Web Accessibility Engineering

**Scope**: Universal — inclusive design for all users (WCAG 2.1 AA minimum, WCAG 2.2 where available).

## Semantic HTML & Page Structure

### 1. Document Outline
- Single `<h1>` as top-level heading
- Hierarchical: `<h1>` → `<h2>` → `<h3>` → ...
- Landmarks: `<header>`, `<nav>`, `<main>`, `<aside>`, `<footer>`, `<nav aria-label="...">`
- Landmark verification: `axa` (aXe), NVDA/VoiceOver "landmarks" rotor

### 2. Form Accessibility
| Element | Required | Pattern |
|---------|----------|---------|
| `<label>` | Yes | `htmlFor` matches `<input>` `id` |
| `<input>` | Yes | Associated `<label>` or `aria-label`/`aria-labelledby` |
| `<select>` | Yes | `<label>` or `aria-label`, `<option>` with value |
| `<textarea>` | Yes | Associated `<label>` |
| `<button>` | Yes | Text describing action (not "click here") |
| `<form>` | Yes | `action` attribute or form submit handler |

### 3. Tables
- `<th>` with `scope="col"` / `scope="row"` 
- Summary/caption for data tables
- Linear reading order (screen reader)
- Complex tables: `id` + `headers` attribute pattern

### 4. Landmarks & Navigation
- `role="navigation"` (redundant with `<nav>`, but safe)
- `aria-label` / `aria-labelledby` for non-semantic regions
- Skip links: `<a href="#main-content" class="skip-link">Skip to main content</a>`
- Focusable regions with `tabindex="0"` only when needed

## Keyboard Navigation (WCAG 2.1 §2.1)

### 1. Focus Order
- Logical: DOM order (source order) = visual order
- Tabindex: `tabindex="0"` adds to natural flow; `tabindex="-1"` removes, JS re-adds
- Avoid `tabindex > 1` (disables Tab key navigation)

### 2. Focus Management
- **Modal dialogs**: `focus` to first interactive element on open, restore on close
- **Skip links**: Focus to target on open, hide focus ring (reveal on `:focus-visible`)
- **Toast notifications**: Focus trap optional, announce via ARIA live region
- **Error validation**: Focus first error, `aria-describedby` links

### 3. ARIA Patterns (Use Native When Possible)
| Pattern | Native Equivalent | ARIA Roles/Properties |
|---------|-------------------|----------------------|
| Modal dialog | `<dialog>` | `role="dialog"`, `aria-modal="true"`, `aria-labelledby`, `aria-describedby`, `escaped` focus trap |
| Tabs | List + panels | `role="tablist"`, `role="tab"`, `role="tabpanel"`, `aria-controls`, `aria-selected`, keyboard nav (←→) |
| Accordion | Details/Summary | `<details>` + `<summary>` preferred; `role="button"`, `aria-expanded`, `aria-controls` if custom |
| Dropdown | `<select>` | Native; custom: `role="combobox"`, `aria-expanded`, `aria-autocomplete`, `aria-activedescendant` |
| Menubar | `<nav>` + custom | `role="menubar"`, `role="menu"`, `role="menuitem"`, `aria-haspopup`, arrow keys |
| Tooltip | Native `title` (limited) | `role="tooltip"`, `aria-describedby`, position via CSS, hide on blur |

## Color & Visual

### 1. Color Contrast (WCAG 2.1 AA)
- Normal text: 4.5:1 minimum (large text: 3:1 — 18pt+ or 14pt+ bold)
- UI components & graphical objects: 3:1 minimum
- Large text (18pt/14pt bold): 3:1 minimum
- Tools: `axe-core`, `wave`, `contrast-ratio.com`, `onium.com`

### 2. Non-Color Cues
- Never use color alone to convey meaning
- Error: `"Error:"` text + icon + color
- Success: `"Success:"` text + checkmark + color
- Required marker: `*` + text + color

### 3. Reduced Motion
- Respect `prefers-reduced-motion: reduce`
- Skip spinners/animations or make them static
- CSS: `@media (prefers-reduced-motion: reduce) { /* reduced */ }`

## Assistive Technology Testing

### Screen Readers
| OS | Screen Reader | Test Commands |
|----|---------------|---------------|
| Windows | NVDA (free), JAWS (commercial) | `nvda-clients` / JAWS scripts |
| macOS | VoiceOver (built-in) | `Cmd+F5`, rotor gestures |
| iOS | VoiceOver (built-in) | `Triple-click Side button` |
| Android | TalkBack (built-in) | `Volume + Power 2sec` |
| Linux | Orca (built-in) | Desktop accessibility |

### Test Checklists
1. **All interactive elements focusable** (Tab → visible focus ring)
2. **Reading order correct** (DOM → screen reader)
3. **Forms label-associated** (test with NVDA/VoiceOver "focus + read")
4. **Color conveys meaning** + **text alternative** (non-color cue)
5. **Dynamic content announced** (live region, toast, modal)
6. **Keyboard-only operable** (no mouse needed)
7. **Focus visible** (contrast > 3:1 on focus ring)
8. **Language declared** (`<html lang="...">`)

### Automated Tools (Run CI)
- **axe-core** (via jest-axe, vitest-axe)
- **wave** (Web Accessibility Evaluation)
- **Lighthouse a11y** (score ≥ 90)
- **pa11y** (CI runner)
- **@testing-library/react** a11y queries

## Deliverables
- `ACCESSIBILITY_REPORT.md` — WCAG compliance score, violations with WCAG refs
- `FOCUS_ORDER.md` — DOM order, skip links, tab sequence
- `ARIA_PATTERNS.md` — documented ARIA usage per component
- `CONTRAST_ANALYSIS.md` — color pairs, ratios, fix recommendations
- `AUTOMATED_TEST_SETUP.md` — jest-axe/vitest-axe CI config

## When Invoked
Run during frontend implementation. Blocks merge if WCAG AA violations unresolved.

## CI Integration
```bash
# jest-axe example
test('page has no accessibility violations', async () => {
  const { default: axe } = require('jest-axe');
  const { component } = render(<MyPage />);
  const { pass, failures } = await axe(component);
  expect(pass).toBe(true);
  console.table(failures);
});
```