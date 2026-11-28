---
name: cpanel-email-management
description: cPanel email management — Email Accounts, Forwarders, Email Routing, Autoresponders, Default Address, Mailing Lists, Track Delivery, Email Filters, Spam Filters, Deliverability, SPF/DKIM/DMARC, SMTP/IMAP/POP3, Webmail, quotas.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel Email Management

## Purpose

Manage email accounts, routing, filters, and deliverability through cPanel.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| List email accounts | UAPI `Email::listpops` | STRUCTURAL |
| Add email account | UAPI `Email::addpop` / UI | STRUCTURAL |
| Remove email account | UAPI `Email::delpop` / UI | STRUCTURAL |
| Forwarders | UAPI `Email::listforwarders` | STRUCTURAL |
| Email routing | UAPI `Email::getmailserver_info` | STRUCTURAL |
| Autoresponders | UAPI `Email::listautoresponders` | STRUCTURAL |
| Default Address | UAPI `Email::get_default_addr` | STRUCTURAL |
| Mailing lists | UAPI `Email::listmailinglists` | STRUCTURAL |
| Track Delivery | UAPI `Email::track_delivery` | STRUCTURAL |
| Spam filters | UAPI `Email::get_spamfilter_config` | STRUCTURAL |
| Deliverability | UAPI `Email::get_deliverability` | STRUCTURAL |
| SPF/DKIM/DMARC | UAPI `Email::get_spf`, `Email::get_dkim`, `Email::get_dmarc` | STRUCTURAL |
| SMTP/IMAP/POP3 | UAPI `Email::get_mailserver_info` | STRUCTURAL |
| Quota | UAPI `Email::get_quota` | STRUCTURAL |

## UAPI Endpoints

- `Email::listpops`, `Email::addpop`, `Email::delpop` — accounts
- `Email::listforwarders`, `Email::addforwarder` — forwarders
- `Email::getmailserver_info` — routing
- `Email::listautoresponders`, `Email::addautoresponder` — autoresponders
- `Email::get_spf`, `Email::get_dkim`, `Email::get_dmarc` — deliverability

## Safety

- Account creation/deletion requires approval.
- Credentials never logged.

## Diagnostics

- SMTP connectivity (port 587/465).
- DNS-based deliverability checks (SPF/DKIM/DMARC records).
- Mailbox quota vs usage.