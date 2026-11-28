---
name: cpanel-ssl-security
description: cPanel SSL/TLS management — SSL certificates, SSL Hosts, AutoSSL, Let's Encrypt integration, CAA records, certificate inspection, SSL installation, TSV/TSR generation, private key management, SSL verification, SNI, wildcard certs, certificate expiration monitoring.
metadata:
  type: sub-skill
  parent: cpanel-complete-administration
  status: CONFIGURED
---

# cPanel SSL/TLS Security

## Purpose

Manage SSL certificates and TLS configuration through cPanel.

## Key Operations

| Operation | Method | Verification |
|-----------|--------|--------------|
| SSL certificate list | UAPI `SSL::listcrt`, UI | STRUCTURAL |
| Generate/Install SSL | UAPI `SSL::installcrt` / UI | STRUCTURAL |
| AutoSSL check | UAPI `AutoSSL::check_autossl_status`, `AutoSSL::generate_autossl_cert` | STRUCTURAL |
| Let's Encrypt integration | UAPI `AutoSSL::create_lets_encrypt_cert` / UI | STRUCTURAL |
| Certificate inspection | UI / `SSL::listcrt` | STRUCTURAL |
| Private key management | UI / UAPI | STRUCTURAL |
| CAA record management | UI / UAPI | STRUCTURAL |
| SSL Hosts management | UAPI `SSL::listsslhsts` | STRUCTURAL |
| SNI management | UI | STRUCTURAL |
| Expiration monitoring | UI alerts / custom script | STRUCTURAL |

## UAPI Endpoints

- `SSL::listcrt` — list certificates
- `SSL::installcrt` — install cert
- `AutoSSL::check_autossl_status` — AutoSSL
- `AutoSSL::generate_autossl_cert` — AutoSSL cert
- `AutoSSL::create_lets_encrypt_cert` — Let's Encrypt
- `SSL::listsslhsts` — SSL Hosts

## Safety

- Certificate installation requires approval.
- AutoSSL operations are destructive to existing certs; requires approval.

## Diagnostics

- Check cert expiry dates.
- Validate CAA records.
- Verify SNI configuration.
- AutoSSL recommended cert cycle status.