---
description: Run the Playwright multi-viewport visual QA loop for the current project
agent: code
model: anthropic/claude-opus-5
---

Run the visual QA loop:
- Capture screenshots for viewports 360px, 390px, 430px, 768px, 1024px, 1280px, 1440px, 1920px for `fa` (rtl) and `en` (ltr) as applicable.
- Verify `document.documentElement.scrollWidth === document.documentElement.clientWidth` and `body overflowX === visible`.
- Verify zero console/page errors.
- Capture `contact-*.png` baseline screenshots.
- Record results in `%USERPROFILE%\KiloResources\AutonomousMission\VALIDATION_REPORT.md`.

Never use `overflow-x: hidden`/`clip` as a workaround; fix root cause instead.
