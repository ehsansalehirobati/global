---
name: browser-screenshot-pdf
description: Browser screenshot and PDF generation — full page screenshots, clip screenshots, PNG/JPEG/WebP formats, omitBackground, animation control, screenshot timeouts, fullPage screenshots with scroll, viewport screenshots, PDF generation with format/margin/printBackground/scale/landscape/portrait, page-to-PDF conversion.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser Screenshot & PDF

## Purpose

Capture screenshots and generate PDFs from rendered pages with full format and quality control.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Full page screenshot | `page.screenshot({ fullPage: true })` | STRUCTURAL |
| Clip screenshot | `page.screenshot({ clip: {...} })` | STRUCTURAL |
| Element screenshot | `elementHandle.screenshot()` | STRUCTURAL |
| PNG format | `page.screenshot({ type: 'png' })` | STRUCTURAL |
| JPEG format | `page.screenshot({ type: 'jpeg', quality: 80 })` | STRUCTURAL |
| WebP format | `page.screenshot({ type: 'webp' })` | STRUCTURAL |
| Omit background | `omitBackground: true` | STRUCTURAL |
| Animation disabled | `animations: 'disabled'` | STRUCTURAL |
| PDF generation | `page.pdf({ path, format, margin })` | STRUCTURAL |
| PDF landscape/portrait | `page.pdf({ landscape })` | STRUCTURAL |
| PDF print background | `page.pdf({ printBackground })` | STRUCTURAL |
| PDF scale | `page.pdf({ scale })` | STRUCTURAL |

## Safety

- File system writes require explicit path approval.
- No sensitive content in screenshots without approval.