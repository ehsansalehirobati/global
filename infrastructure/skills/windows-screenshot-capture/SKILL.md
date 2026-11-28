---
name: windows-screenshot-capture
description: Windows screenshot capture — window screenshot, crop screenshot, composite desktop screenshot, display screenshot, scale, include owned transient windows, PNG blocks, metadata, screenshotId for pixel-accurate clicks, scale 1 normalizes to 96 DPI.
metadata:
  type: sub-skill
  parent: windows-complete-computer-control
  status: CONFIGURED
---

# Windows Screenshot Capture

## Purpose

Capture screenshots of windows, displays, and desktop with full metadata.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Window screenshot | `computer-use_get_window_state` (include_screenshot: true) | OPERATIONALLY VERIFIED |
| Cropped window | `computer-use_get_window_state` (crop) | OPERATIONALLY VERIFIED |
| Desktop composite | `computer-use_get_desktop_state` | OPERATIONALLY VERIFIED |
| Single display | `computer-use_get_display_state` | OPERATIONALLY VERIFIED |
| Scale | `scale` param (1 = 96 DPI) | OPERATIONALLY VERIFIED |
| ScreenshotId | Returned ID for pixel-accurate clicks | OPERATIONALLY VERIFIED |
| Owned transients | Include owned popup windows | OPERATIONALLY VERIFIED |

## Safety

- Screenshots may capture sensitive content; handle appropriately.
- No automatic saving; must explicitly save returned PNG blocks.