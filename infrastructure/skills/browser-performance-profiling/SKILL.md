---
name: browser-performance-profiling
description: Browser performance profiling — performance.metrics(), timer(), frameTiming(), LCP/CLS/FID/INP measurement, Core Web Vitals, resource timing, navigation timing, long tasks, memory usage, frame rate, network throttling, viewport performance metrics, timing reports.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser Performance Profiling

## Purpose

Profile page performance and measure Core Web Vitals through browser automation.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Performance metrics | `page.performance.metrics()` | STRUCTURAL |
| Timer | `page.evaluate(() => performance.now())` | STRUCTURAL |
| Frame timing | `page.frameTiming()` | STRUCTURAL |
| LCP measurement | Web Vitals JS or layout shift | STRUCTURAL |
| CLS measurement | Layout Shift API | STRUCTURAL |
| FID/INP | Long task monitoring | STRUCTURAL |
| Resource timing | `performance.getEntriesByType('resource')` | STRUCTURAL |
| Navigation timing | `performance.getEntriesByType('navigation')` | STRUCTURAL |
| Long tasks | PerformanceObserver longtask | STRUCTURAL |
| Memory usage | `performance.memory` (Chromium only) | STRUCTURAL |
| Frame rate | requestAnimationFrame loop | STRUCTURAL |

## Output

```json
{
  "metrics": {"LCP": 1.2, "CLS": 0.05, "FID": 50, "INP": 80},
  "timings": {"navigation": 200, "domContentLoaded": 350, "load": 450},
  "resources": [{"name": "image.png", "duration": 120, "size": 51200}]
}
```

## Safety

- Read-only profiling; no injection without approval.