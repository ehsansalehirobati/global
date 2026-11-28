---
name: persian-rtl-web-engineering
description: Reusable Persian/Arabic RTL web engineering — Vazirmatn typography, line-height, letter-spacing, dir handling, numbering (persian digits), text extraction, layout, content generation, compliance for web-facing Persian content.
---

# Persian RTL Web Engineering

**Scope**: Universal — Persian/Arabic RTL web content.

## Typography
- Font: Vazirmatn family/stack.
- line-height >= 1.8 for Persian.
- letter-spacing adjustments.
- dir=rtl, lang=fa-IR.
- Persian digits for numbers/counters.

## Content
- Unicode text handling; bidi-safe.
- Numbers: Persian digits.
- Text extraction (OpenKatana compositions for shaped multilingual text).
- Content generation in Persian.

## Validation
- Typography QA via skill checks; visual QA per persian-rtl.

## References
- `C:\Users\lenovop50\.config\kilo\skills\persian-rtl\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\website-design-intelligence\SKILL.md`
- `C:\Users\lenovop50\.config\kilo\skills\deltadasht-design-system\SKILL.md`

## Operational Limits
- Persian content generation requires human review (no fabrication).

## Failure Recovery
- Font coverage gaps → list_fonts missing check; adapt.
- If font unsupported → fallback documented.