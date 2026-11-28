---
name: cpanel-domain-management
description: cPanel domain management — addon domains, subdomains, aliases/parked domains, redirects, document roots, zone editing, DNS management, domain pointers, navigation between Domain Manager, Zone Editor, and DNS zones.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Domain Management

## Purpose

Manage all domain types within cPanel and inspect DNS configuration.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Addon domain creation | UAPI `DomainAlias::adddomain` / UI | STRUCTURAL |
| Subdomain creation | UAPI `SubDomain::addsubdomain` / UI | STRUCTURAL |
| Alias/parked domain creation | UAPI `DomainAlias::addalias` / UI | STRUCTURAL |
| Redirect creation | UAPI `Redirect::addredirect` / UI | STRUCTURAL |
| Zone Editor (A/AAAA/CNAME/MX/TXT/SPF/DKIM/DMARC/NS) | UAPI `ZoneEdit::listzones`, `ZoneEdit::addzone`, `ZoneEdit::removezone` | STRUCTURAL |
| DNS Management (advanced) | WHM API / UI | RESTRICTED |
| Document root inspection | UI / `Homedir::listhomes` | STRUCTURAL |
| Domain pointers | UAPI `DomainAlias::addparkeddomain` / UI | STRUCTURAL |
| Subdomain removal | UAPI `SubDomain::removedomain` / UI | STRUCTURAL |
| Alias removal | UAPI `DomainAlias::removealias` / UI | STRUCTURAL |

## UAPI Endpoints

- `DomainAlias::addalias`, `DomainAlias::removealias` — aliases
- `SubDomain::addsubdomain`, `SubDomain::removedomain` — subdomains
- `Redirect::addredirect`, `Redirect::remove` — redirects
- `ZoneEdit::listzones`, `ZoneEdit::addzone`, `ZoneEdit::removezone` — DNS
- `DomainAlias::addparkeddomain`, `DomainAlias::removeparkeddomain` — parked

## Feature Discovery Output

```json
{
  "domains": ["example.com", "example2.com"],
  "subdomains": ["blog.example.com", "shop.example.com"],
  "aliases": ["parked-domain.com"],
  "redirects": [{"source": "old.com", "target": "new.com", "type": "301"}],
  "zone_records": [{"type": "A", "name": "@", "value": "1.2.3.4"}, {"type": "TXT", "name": "_spf", "value": "v=spf1 include:_spf.example.com ~all"}],
  "document_roots": [{"domain": "example.com", "root": "/home/username/public_html"}]
}
```

## Safety

- Domain creation requires explicit approval.
- DNS changes require provider authorization.
- All outputs are read-only unless mutation is explicitly approved.