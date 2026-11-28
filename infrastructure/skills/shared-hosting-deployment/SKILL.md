---
name: shared-hosting-deployment
description: Shared hosting deployment — cPanel, Plesk, and direct FTP/SFTP deployment for static HTML + PHP + Node.js applications, .htaccess/web.config configuration, database import, SSL certificate setup, and DNS propagation verification for production websites on shared hosting environments.
---

# Shared Hosting Deployment

**Scope**: Universal — deploy and verify websites on shared hosting (primary target per mission requirements).

## Hosting Environment Models

### 1. cPanel/Softaculous (Most Common)
- **File Manager**: Upload via web UI or FTP
- **File Transfer**: SFTP (`sftp://user@shared.hosting.ip`) — preferred over HTTPS File Manager
- **File Structure**: 
  - `public_html/` — Document root (all public assets)
  - `public_html/.htaccess` — Apache rewrite rules
  - `public_html/500.shtml`, `404.shtml` — Error documents
  - `public_html/.well-known/` — SSL, verification files

### 2. Plesk (Parallels)
- **File Manager**: Integrated web-based manager
- **File Transfer**: FTP/SFTP, also WebDNA
- **File Structure**: 
  - `httpdocs/` — Document root
  - `httpsdocs/` — HTTPS-only content (if separate)
  - `private/` — Non-public files

### 3. Managed WordPress Hosting
- **File Structure**: `wp-content/themes/`, `wp-content/plugins/`
- **WP Admin**: `/wp-admin` — separate from site files
- **SFTP**: Same credentials as WordPress dashboard

## Static HTML + PHP Deployment (Primary)

### File Transfer
```bash
# SFTP (recommended)
sftp user@shared.hosting.ip

# Navigation
ls               # list current remote dir
cd public_html   # change to document root
put localfile.txt  # upload single file
mput *.html       # upload multiple files
prompt            # toggle interactive upload
exit              # quit sftp

# Or one-shot via curl (static only)
curl -T index.html sftp://user@host//public_html/index.html
```

### .htaccess (Apache mod_rewrite)
```apache
# 1. Security headers
<IfModule mod_headers.c>
  Header always set X-Content-Type-Options "nosniff"
  Header always set X-Frame-Options "SAMEORIGIN"
  Header always set Referrer-Policy "strict-origin-when-cross-origin"
  Header always set Content-Security-Policy "default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; font-src 'self'; connect-src 'self'; img-src 'self'; frame-src 'self'; media-src 'self'; navigator-src 'self'"
</IfModule>

# 2. SEO-friendly redirects
Redirect 301 /old-page.html /new-page.html

# 3. WWW → non-www (or reverse)
RewriteEngine On
RewriteCond %{HTTP_HOST} ^www\.example\.com [NC]
RewriteRule ^(.*)$ https://example.com/$1 [R=301,L]

# 4. Cache control
<FilesMatch "\.(html|css|js|png|jpg|jpeg|gif|svg|webp)$">
  Header set Cache-Control "max-age=31536000, public"
</FilesFilesMatch>

# 5. Gzip compression
<IfModule mod_deflate.c>
  AddOutputFilterByType DEFLATE text/html text/css application/javascript application/json
</IfModule>

# 6. ETag removal (for proxy caching)
FileETag None

# 7. PHP handler (suPHP or fcgid)
AddHandler application/x-httpd-php .php
AddType application/x-httpd-php .php
PHP_RunningVersion 8.2
# Or with fcgid:
<FilesMatch "\.php$">
  SetHandler fcgid-script
  FcgidInitialEnv PHP_VER 82
</FilesMatch>
```

### PHP Configuration (per directory or .htaccess)
```apache
# PHP version select (cPanel)
SelectPHPVersion 8.2

# Local php.ini settings
php_value upload_max_filesize 64M
php_value post_max_size 128M
php_value max_execution_time 30
php_value max_input_time 60
php_value display_errors 0
php_value error_reporting E_ALL & ~E_NOTICE & ~E_DEPRECATED & ~E_STRICT
```

### Database Access (cPanel/Softaculous)
1. **MySQL® Databases** → Create DB + user
2. **phpMyAdmin** → Import `.sql` (compressed .gz recommended)
3. **Remote MySQL** → Add client IP to remote list (if needed)
4. **Connection config**: `localhost` usually works; use `DB_HOST: localhost`

### SSL Certificate Setup (Let's Encrypt via cPanel)
1. **SSL/TLS Status** → "Manage SSL sites"
2. Select domain → "Generate SSL" (AutoLet's Encrypt)
3. Verify: `https://example.com` → padlock green
4. **Force HTTPS**: Add to `.htaccess`:
   ```apache
   RewriteEngine On
   RewriteCond %{HTTPS} off
   RewriteRule ^(.*)$ https://%{HTTP_HOST}$1 [R=301,L]
   ```

### DNS & Domain Configuration
- **A record**: `@` → shared hosting IP
- **CNAME**: `www` → `@` (or direct A record)
- **TXT**: `v=spf1 -all` (SPF record, tighten later per needs)
- **Propagation**: 24-48h; verify with `dig example.com +short`

## Node.js on Shared Hosting (Limited)

### Option A: Serverless Functions (Recommended)
- Cloudflare Workers: `npm run deploy` → `workers.dev` subdomain
- Vercel: `vercel deploy` — connect repo, auto-deploy
- Netlify: `netlify deploy` — drag `dist/` or connect GitHub

### Option B: cPanel Node.js App (Limited)
1. **Node.js Selector**: Setup version (14/16/18/20)
2. **Application Root**: `public_html/my-app/`
3. **Startup File**: `index.js` or `server.js`
4. **Port**: cPanel assigns available port (not user-configurable)
5. **Environment**: `.env` in app root, read at runtime
5. **Logs**: Tail via cPanel "Node.js Logs"

### Option C: CGI Script (Fallback)
- `public_html/cgi-bin/app.cgi` — executable script
- Shebang: `#!/usr/bin/env node`
- Slow, not recommended for production

## Deployment Workflow (Complete)

### Pre-Deploy Checklist
- [ ] `npm run build --if-present` → `dist/` verified
- [ ] `npx tsc --noEmit` PASS (0 errors)
- [ ] `.htaccess` tested on local Apache (optional: Docker)
- [ ] Database migration scripts reviewed
- [ ] SSL certificate provisioned
- [ ] DNS A record → hosting IP
- [ ] Analytics/ tracking IDs documented
- [ ] Backup of existing site (download `public_html/`)

### Step-by-Step Deploy

#### 1. Files
```bash
# Via SFTP (interactive, safe)
sftp user@host
> cd public_html
> mput dist/*   # upload entire dist
> put .htaccess # upload Apache config
> exit

# Via one-shot (static only, no .htaccess)
curl -T dist/index.html sftp://user@host//public_html/index.html
```

#### 2. Database
```bash
# Via phpMyAdmin web UI
# Or CLI (if hosting allows):
mysql -u db_user -p db_name < database/migrations/20240115_create_users.sql
```

#### 3. SSL
- Let's Encrypt → cPanel "Manage SSL" → Generate
- Add `.htaccess` force-HTTPS (see above)

#### 4. DNS
```bash
# Update A record at domain registrar
# Point @ to: shared.hosting.ip
# Wait 24-48h, verify: dig example.com +short
```

#### 5. Post-Deploy Verification
```bash
# Health checks
curl -I https://example.com/     # 200, headers
curl -s https://example.com/     # page loads
curl -s https://example.com/api/ # API endpoint

# Verify SSL
openssl s_client -connect example.com:443 -servername example.com | grep -E "Verify return code|subject="

# Check .htaccess
curl -I https://example.com/     # security headers present

# Check database
mysql -u db_user -p db_name -e "SELECT COUNT(*) FROM users;"
```

### Rollback Plan
1. Download existing `public_html/` to local backup
2. Revert `.htaccess` to previous version
3. Re-import previous database dump
4. Re-point DNS to previous IP (if changed)
5. Verify: all pages load, forms submit, SSL padlock

## Deliverables
- `DEPLOYMENT_CHECKLIST.md` — pre-deploy, deploy, post-deploy items
- `HTACCESS_CONFIG.md` — complete `.htaccess` template
- `SSL_DEPLOY_GUIDE.md` — Let's Encrypt + force HTTPS
- `DATABASE_DEPLOY_GUIDE.md` — import, verify, rollback
- `DNS_DEPLOY_GUIDE.md` — A record update, propagation verification

## When Invoked
Run when project reaches production deployment phase. Supports shared hosting primary target.

## Hosting Provider Comparison

| Provider | Control Panel | Node.js | PHP | SSL | File Transfer | Best For |
|----------|--------------|---------|-----|-----|----------------|----------|
| **Shared Hosting (generic)** | cPanel/psk | Limited (Option B) | Native | Let's Encrypt | SFTP/FTP | Static + PHP sites, beginners |
| **InMotion** | cPanel | Option B | Native | Let's Encrypt | SFTP | Small biz, WP sites |
| **A2 Hosting** | cPanel | Option B | Native | Let's Encrypt | SFTP | Performance-oriented |
| **SiteGround** | Custom (cPanel under) | Limited | Native | Let's Encrypt | SFTP | Managed WP |
| **DreamHost** | Panel (1-click) | Limited | Native | Let's Encrypt | SFTP | Unlimited traffic |