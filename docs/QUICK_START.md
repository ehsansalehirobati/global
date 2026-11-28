# MIGRATION NOTE
**Migrated from:** C:\Users\lenovop50\KiloResources\FashionCommerce\Reports\QUICK_START.md
**Migration date:** 2026-11-25
**Migration phase:** GLOBAL ENVIRONMENT — MIGRATION GAP CLOSURE
**Status:** Migrated to global environment for independent availability; original preserved at source path.
**Source scope:** Fashion Commerce Lab (project-local); migrated as reusable documentation.

---
# Quick Start â€” Fashion Commerce Lab

## Setup

```powershell
cd C:\Users\lenovop50\KiloResources\projects\fashion-commerce-lab
npm install --legacy-peer-deps
```

## Build

```powershell
npm run build
```

Output: `dist/` with index.html, assets (JS ~236 kB, CSS ~11 kB).

## Dev Server

```powershell
npm run dev
```

Default port: 5173. If occupied (main MiniRoyal site uses 5173), specify:

```powershell
npx vite --port 5180 --strictPort
```

## Unit Tests

```powershell
npx vitest run
```

28 tests across security, cart, order-state, payment, analytics, recommendation.

## Playwright QA

```powershell
$env:PLAYWRIGHT_BASE_URL = 'http://localhost:5180'
npx playwright test
```

3 browser tests: catalog RTL render, product page size recommendations, cart add and persist.

## Reference Project Structure

```
src/
  data/products.ts      â€” products, variants, brands, colors, sizes
  lib/
    security.ts         â€” validateAmountRial, rialToToman, tomanToRial, formatPrice, validateEmail, validatePhone, sanitizeInput
    cart.ts             â€” addToCart, removeFromCart, clearCart, useCart, getCartLines, getCartTotal, getCartItemCount
    order-state.ts      â€” createOrderFromCart, transitionOrder, canTransition, isTerminal
    payment.ts          â€” mockPaymentAdapter (requestPayment, verifyCallback, refund)
    analytics.ts        â€” trackEvent, trackAddToCart, trackPaymentSuccess, trackOrderComplete, getEvents, clearEvents
    recommendation.ts   â€” recommendSizes, recommendProducts, getOutfit
    validation.test.ts  â€” 28 unit tests
  App.tsx               â€” catalog, product page, checkout, cart drawer
  main.tsx              â€” React StrictMode bootstrap
  styles/tailwind.css   â€” design tokens
tests/
  lab.spec.ts           â€” 3 Playwright QA tests
```

## Validation Evidence

- TypeScript: 0 errors (`tsc --noEmit` pass)
- Vite build: PASS (236.59 kB JS, gzip 73.37 kB)
- Unit tests: 28/28 pass
- Playwright: 3/3 pass
- No horizontal overflow: `document.documentElement.scrollWidth <= document.documentElement.clientWidth` verified
