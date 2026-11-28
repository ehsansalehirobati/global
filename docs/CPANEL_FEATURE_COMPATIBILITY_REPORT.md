# cPanel Feature Compatibility Report — Phase 11

**Scope**: cPanel shared hosting via UAPI (https://api.docs.cpanel.net/)  
**Status**: STRUCTURAL — documented endpoints only; no live credentials available

## Feature Areas (18)

| Area | UAPI Module(s) | Operations | Verification |
|------|----------------|------------|--------------|
| Dashboard/Account | Branding, Quota, Bandwidth, Stats, ErrorLog, Contact, UserPrefs | 7 | STRUCTURAL |
| Domain Management | DomainAlias, SubDomain, Redirect, ZoneEdit | 4 | STRUCTURAL |
| DNS Management | ZoneEdit | 1 | STRUCTURAL |
| File Management | FileManager, Quota | 2 | STRUCTURAL |
| FTP/SFTP | FTP | 1 | STRUCTURAL |
| Database (MySQL) | Mysql | 1 | STRUCTURAL |
| Email | Email | 1 | STRUCTURAL |
| SSL/TLS | SSL, AutoSSL | 2 | STRUCTURAL |
| PHP Runtime | MultiPHP | 1 | STRUCTURAL |
| Node.js Runtime | NodeJS | 1 | STRUCTURAL |
| Cron | Cron | 1 | STRUCTURAL |
| Backup | Backup | 1 | STRUCTURAL |
| Git Deployment | VersionControl | 1 | STRUCTURAL |
| UAPI Automation | (Wrapper) | 1 | STRUCTURAL |
| Troubleshooting | ErrorLog, various | 1 | STRUCTURAL |
| Performance | Quota, Bandwidth, various | 1 | STRUCTURAL |
| Security Auditing | ModSecurity, various | 1 | STRUCTURAL |
| Terminal Access | (Shell) | 1 | STRUCTURAL |

## Endpoints per Area (Sample)

- **Domains**: `DomainAlias::addalias`, `SubDomain::addsubdomain`, `Redirect::addredirect`, `ZoneEdit::add_zone_record`
- **DNS**: `ZoneEdit::listzones`, `ZoneEdit::addzone`, `ZoneEdit::remove_zone_record`
- **Files**: `FileManager::listfiles`, `FileManager::upload_files`, `FileManager::mkdir`, `FileManager::chmod`
- **Databases**: `Mysql::ListDatabases`, `Mysql::CreateDatabase`, `Mysql::CreateUser`, `Mysql::GrantPrivileges`
- **Email**: `Email::listpops`, `Email::addpop`, `Email::delpop`, `Email::addforwarder`
- **SSL**: `SSL::listcrt`, `SSL::installcrt`, `AutoSSL::generate_autossl_cert`
- **PHP**: `MultiPHP::list_php_versions`, `MultiPHP::set_default_php_version`, `MultiPHP::php_ini`
- **Node.js**: `NodeJS::listapps`, `NodeJS::create_app`, `NodeJS::deleteapp`, `NodeJS::restartapp`
- **Cron**: `Cron::listjobs`, `Cron::addjob`, `Cron::removejob`
- **Backup**: `Backup::listbackups`, `Backup::generate_full_backup`, `Backup::restore_full_backup`
- **Git**: `VersionControl::create_repo`, `VersionControl::list_repos`, `VersionControl::deploy_repo`

## Blockers

- **No live credentials**: cPanel username/password/API token unavailable
- **Hostinger MCP**: OAuth-blocked; no live API access
- **Feature discovery**: Cannot build live feature matrix without account access

## Path to Verification

1. Obtain cPanel API token (via cPanel UI → Manage API Tokens)
2. Execute UAPI calls against live endpoint
3. Build live feature matrix (available/unavailable/restricted/untested)
4. Validate mutation operations with explicit approval
5. Produce live cPanel Capability Verification Report

## Safety

- All mutations require explicit approval.
- Credentials never logged.
- Read-only discovery preferred.