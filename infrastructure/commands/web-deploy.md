# Kilo web-deploy

## Description
Deploy a production build to shared hosting (primary: cPanel/SFTP). Verifies build, uploads artifacts, configures .htaccess, provisions SSL, and updates DNS.

## Usage
```powershell
# From the project root:
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\web-deploy.ps1" -Domain "example.com" -HostingIP "203.0.113.42" -SFTPUser "user" -SFTPPassword "pass"
```

## Behavior
1. Verify `npm run build --if-present` succeeds (exit 0).
2. Run `npx tsc --noEmit`; halt on errors (exit 2).
3. Verify `.htaccess` exists in `dist/`; generate if missing per `HTACCESS_CONFIG.md` template.
4. Upload `dist/` via SFTP to `public_html/` on hosting IP.
5. Upload `.htaccess` to `public_html/` root.
6. Provision Let's Encrypt SSL via cPanel API or manual generation.
7. Add `.htaccess` force-HTTPS rewrite (Redirect 301 http → https).
8. Update DNS A record at domain registrar → hosting IP.
9. Verify: `curl -I https://example.com/` → 200, security headers present.
10. Verify: `openssl s_client -connect example.com:443` → valid cert, padlock.
11. Report success or halt with exact failure step.

## Exit Codes
- 0 — deploy complete, site live over HTTPS
- 1 — build failed or tsc errors
- 2 — SFTP upload failed
- 3 — SSL provisioning failed
- 4 — DNS update failed or propagation timeout (> 48h)