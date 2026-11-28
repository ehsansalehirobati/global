---
name: cpanel-uapi-automation
description: cPanel UAPI automation — standardized UAPI call wrapper, request signing, response validation, error handling, pagination, rate limiting, audit logging, automated feature discovery matrix generation, batch UAPI execution.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel UAPI Automation

## Purpose

Provide a standardized, safe wrapper for executing UAPI calls with proper signing, validation, and error handling.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| UAPI request builder | Python/Node wrapper | STRUCTURAL |
| Request signing | cPanel token auth mechanism | STRUCTURAL |
| Response validation | JSON schema + `is_valid` check | STRUCTURAL |
| Error handling | Structured error extraction | STRUCTURAL |
| Pagination support | `list` type endpoints | STRUCTURAL |
| Rate limiting | Configurable delays | STRUCTURAL |
| Audit logging | Per-call log entry | STRUCTURAL |
| Feature matrix generation | Auto-discovery output | STRUCTURAL |
| Batch execution | Parallel/sequenced calls | STRUCTURAL |
| Token management | Secure storage + renewal | STRUCTURAL |

## UAPI Endpoints

- All documented UAPI endpoints (`api.docs.cpanel.net`)
- Auto-discovery via `Branding::get_features`

## Safety

- All UAPI calls require audit logging.
- Response validation before processing.
- Rate limiting always applied.
- Tokens never logged.

## Example Output

```json
{
  "call": "Mysql::CreateDatabase",
  "params": {"database": "my_db"},
  "result": {"status": 1, "messages": null},
  "audit_id": "2026-11-26-123456"
}
```