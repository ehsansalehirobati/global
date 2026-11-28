---
name: cpanel-file-manager
description: cPanel File Manager — navigation, file/folder operations (upload/download/create/rename/copy/move/delete), compression/extraction, permissions, ownership, hidden files, symlinks, directory listing, quota checks, public_html/private_html management.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel File Manager

## Purpose

Manage files and directories through the File Manager UI or UAPI.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List files | UAPI `FileManager::listfiles` | STRUCTURAL |
| Upload file | UAPI `FileManager::upload_files` / SFTP | STRUCTURAL |
| Download file | UI / SFTP | STRUCTURAL |
| Create folder | UAPI `FileManager::mkdir` | STRUCTURAL |
| Rename file | UAPI `FileManager::rename_file` | STRUCTURAL |
| Copy/move | UAPI `FileManager::copy_file`, `FileManager::move_file` | STRUCTURAL |
| Delete | UAPI `FileManager::remove_file` | STRUCTURAL |
| Compress/extract | UAPI `FileManager::zip_file`, `FileManager::extract_file` | STRUCTURAL |
| Permissions | UAPI `FileManager::chmod` | STRUCTURAL |
| Ownership | UI / UAPI | STRUCTURAL |
| Hidden files | UI checkbox / UAPI | STRUCTURAL |
| Symlinks | UI / UAPI | STRUCTURAL |
| Quota check | UAPI `Quota::get_quota_info` | STRUCTURAL |

## UAPI Endpoints

- `FileManager::listfiles` — list directory
- `FileManager::upload_files` — upload
- `FileManager::mkdir` — create directory
- `FileManager::rename_file` — rename
- `FileManager::copy_file` — copy
- `FileManager::move_file` — move
- `FileManager::remove_file` — delete
- `FileManager::zip_file` — compress
- `FileManager::extract_file` — extract
- `FileManager::chmod` — permissions

## Safety

- All mutations require explicit approval.
- Deletion is destructive; requires explicit approval.