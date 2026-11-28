---
name: browser-download-handling
description: Browser download handling — waitForDownload, download events, saveAs, path, suggestPath, done(), file type validation, size limits, download directory, multiple concurrent downloads, download cleanup, security scanning, blocked downloads handling.
metadata:
  type: sub-skill
  parent: browser-complete-control
  status: CONFIGURED
---

# Browser Download Handling

## Purpose

Manage browser file downloads safely with path validation and cleanup.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Wait for download | `page.waitForDownload()` | STRUCTURAL |
| Accept download | `download.saveAs(path)` | STRUCTURAL |
| Suggest path | `download.suggestPath()` | STRUCTURAL |
| Download done | `await download.done()` | STRUCTURAL |
| Download path | `download.path()` | STRUCTURAL |
| Download URL | `download.url()` | STRUCTURAL |
| Download size | `download.saveAs()` → file size | STRUCTURAL |
| Cancel download | `download.cancel()` | STRUCTURAL |
| Download directory | Context default downloads path | STRUCTURAL |
| Multiple downloads | Promise.all of waitForDownload | STRUCTURAL |
| Download cleanup | Delete after processing | STRUCTURAL |

## Safety

- File path validation before saveAs.
- No execution of downloaded files without explicit approval.
- File type validation for security.