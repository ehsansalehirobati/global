---
name: cpanel-terminal-access
description: cPanel Terminal access — web-based shell, command execution, environment, PATH, user context, history, job control, security restrictions, safe command execution patterns, output capture, session management.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Terminal Access

## Purpose

Execute commands safely through cPanel's web-based Terminal.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Execute command | Terminal UI / UAPI | STRUCTURAL |
| Environment inspection | `env`, `printenv` | STRUCTURAL |
| PATH / user context | `echo $PATH`, `whoami` | STRUCTURAL |
| Job control | `jobs`, `fg`, `bg` | STRUCTURAL |
| Session management | Terminal tabs | STRUCTURAL |
| History | `history` | STRUCTURAL |
| Security restrictions | chroot, jail, allowed commands | STRUCTURAL |

## Safe Command Patterns

- Read-only: `ls`, `cat`, `head`, `tail`, `grep`, `find`, `df`, `du`, `ps`, `top`, `netstat`, `ss`
- Diagnostic: `php -v`, `node -v`, `npm -v`, `composer --version`, `git --version`
- File operations: `cp -n`, `mkdir -p`, `touch` (with approval)
- Never: `rm -rf`, `chmod -R`, `chown -R`, `dd`, `mkfs`, `fdisk`, `iptables`

## Safety

- All command execution requires explicit approval for mutations.
- Read-only diagnostics allowed by default.
- Session is chrooted/jail; respect boundaries.