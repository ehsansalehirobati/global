---
name: cpanel-php-runtime
description: cPanel PHP runtime management — MultiPHP Manager, MultiPHP INI Editor, PHP version selection, PHP extensions enabling/disabling, PHP configuration (php.ini), PHP compatibility checks, resource limits, Composer, PHP-FPM, PHP config diagnostics.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel PHP Runtime

## Purpose

Manage PHP versions, extensions, and configuration through cPanel.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List PHP versions | UAPI `MultiPHP::list_php_versions` / UI | STRUCTURAL |
| Switch PHP version | UAPI `MultiPHP::set_default_php_version` / UI | STRUCTURAL |
| Enable/disable PHP version | UAPI `MultiPHP::enable_php_version` / UI | STRUCTURAL |
| Configure PHP version | UAPI `MultiPHP::configure_version` / UI | STRUCTURAL |
| PHP extensions | UAPI `MultiPHP::list_extensions`, `MultiPHP::enable_extension`, `MultiPHP::disable_extension` | STRUCTURAL |
| php.ini | UI / UAPI `MultiPHP::php_ini` | STRUCTURAL |
| Composer | Shell / PHP | STRUCTURAL |
| PHP-FPM | UI / config | STRUCTURAL |
| Compatibility checks | `php -m`, `php -v`, `php -i` via CLI | STRUCTURAL |
| Resource limits | `php.ini` directives | STRUCTURAL |

## UAPI Endpoints

- `MultiPHP::list_php_versions`
- `MultiPHP::set_default_php_version`
- `MultiPHP::enable_php_version`
- `MultiPHP::disable_php_version`
- `MultiPHP::configure_version`
- `MultiPHP::list_extensions`
- `MultiPHP::enable_extension`
- `MultiPHP::disable_extension`
- `MultiPHP::php_ini`

## Safety

- Runtime changes require approval.
- Never modify production php.ini without approval.

## Diagnostics

- `php -v`, `php -m`, `php -i` via CLI via Terminal.
- Verify extensions via `php -m`.
- Check resource limits via php.ini.