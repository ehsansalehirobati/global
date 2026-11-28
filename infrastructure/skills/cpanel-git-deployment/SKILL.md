---
name: cpanel-git-deployment
description: cPanel Git deployment — Git Version Control, repository creation/management, remote/GitHub/Bitbucket integration, branch tracking, `.cpanel.yml` deployment automation, deployment scripts, SSH key management, deployment logs.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Git Deployment

## Purpose

Manage Git repositories and deploy code through cPanel Git Version Control.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Create repository | UAPI `VersionControl::create_repo` / UI | STRUCTURAL |
| List repositories | UAPI `VersionControl::list_repos` / UI | STRUCTURAL |
| Delete repository | UAPI `VersionControl::delete_repo` / UI | STRUCTURAL |
| Track branch | UAPI `VersionControl::track_branch` / UI | STRUCTURAL |
| Deploy repository | UAPI `VersionControl::deploy_repo` / UI | STRUCTURAL |
| Pull/push | UAPI / Shell `git pull`, `git push` | STRUCTURAL |
| `.cpanel.yml` deployment | File + UAPI deploy | STRUCTURAL |
| SSH key management | UAPI `SSH::add_ssh_key` | STRUCTURAL |
| Deployment logs | UI / shell log | STRUCTURAL |

## UAPI Endpoints

- `VersionControl::create_repo` — create repo
- `VersionControl::list_repos` — list repos
- `VersionControl::delete_repo` — delete repo
- `VersionControl::track_branch` — track branch
- `VersionControl::deploy_repo` — deploy repo

## Safety

- Git operations require approval.
- Production deployment requires explicit approval.