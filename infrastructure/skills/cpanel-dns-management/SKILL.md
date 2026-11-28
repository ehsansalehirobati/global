---
name: cpanel-dns-management
description: cPanel DNS management — Zone Editor (A, AAAA, CNAME, MX, TXT, SPF, DKIM, DMARC, NS records), TXT/SPF/DKIM/DMARC record inspection, DNS zone import/export, propagation checks, DNSSEC status, authoritative nameserver inspection.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel DNS Management

## Purpose

Inspect and manage DNS records through cPanel Zone Editor.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| Zone listing | UAPI `ZoneEdit::listzones` | STRUCTURAL |
| Zone creation | UAPI `ZoneEdit::addzone` | STRUCTURAL |
| Zone removal | UAPI `ZoneEdit::removezone` | STRUCTURAL |
| Add record | UAPI `ZoneEdit::add_zone_record` | STRUCTURAL |
| Edit record | UAPI `ZoneEdit::edit_zone_record` | STRUCTURAL |
| Delete record | UAPI `ZoneEdit::remove_zone_record` | STRUCTURAL |
| TXT/SPF/DKIM/DMARC inspection | UAPI `ZoneEdit::listzones` + UI | STRUCTURAL |
| Propagation check | External resolver / nslookup | STRUCTURAL |
| DNSSEC status | UI / third-party tool | STRUCTURAL |

## UAPI Endpoints

- `ZoneEdit::listzones` — list zones
- `ZoneEdit::add_zone_record` — add record
- `ZoneEdit::edit_zone_record` — edit record
- `ZoneEdit::remove_zone_record` — remove record

## Feature Discovery Output

```json
{
  "zones": ["example.com", "shop.example.com"],
  "records": [
    {"zone": "example.com", "name": "@", "type": "A", "value": "1.2.3.4", "ttl": 14400},
    {"zone": "example.com", "name": "mail", "type": "MX", "value": "10 mail.example.com", "ttl": 14400},
    {"zone": "example.com", "name": "_dmarc", "type": "TXT", "value": "v=DMARC1; p=none;", "ttl": 14400},
    {"zone": "example.com", "name": "default._domainkey", "type": "TXT", "value": "v=DKIM1; k=rsa; p=...", "ttl": 14400}
  ],
  "nameservers": ["ns1.example.com", "ns2.example.com"],
  "dnssec": false
}
```

## Safety

- DNS mutations require explicit approval.
- SPF/DKIM/DMARC changes require provider authorization.