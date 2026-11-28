# Kilo web-backup

## Description
Create automated backup of database and files, upload to off-site storage (AWS S3 / Backblaze B2), and verify restore procedure. Implements 3-2-1 backup rule.

## Usage
```powershell
# From the project root (or specify paths):
& "C:\Users\lenovop50\Documents\GitHub\global\infrastructure\commands\web-backup.ps1" -DbConnection "postgres://user:pass@host/db" -SitePath "dist/" -BackupDir "C:\backups\local"
```

## Behavior
1. Dump database: `pg_dump` (PostgreSQL) or `mysqldump` (MySQL) → compressed `.sql.gz`.
2. Encrypt with OpenSSL AES-256-GCM: `openssl enc -aes-256-gcm -salt -pbkdf2 -pass pass:$PASSPHRASE`.
3. Upload encrypted dump to off-site: `aws s3 cp` or `b2` CLI → bucket `my-backups-bucket/db/`.
4. Backup `dist/` (production artifacts) → same off-site bucket → `my-backups-bucket/site/`.
5. Backup `config/` (.htaccess, .env, custom) → off-site bucket → `my-backups-bucket/config/`.
6. Apply 3-2-1 rule: 3 copies, 2 media types, 1 off-site (already done via S3/B2).
7. Verify restore (dry-run): decrypt + decompress, `pg_restore` or `mysql`, row count check.
8. Purge local backups older than retention: DB 365 days, files 30 days, config 13 weeks.
9. Write `backup-report.json` with: timestamps, sizes, S3 keys, restore test result.

## Exit Codes
- 0 — backup complete, report written, off-site uploaded
- 1 — db dump failed, encrypt or upload skipped
- 2 — off-site upload failed (local backup may exist)
- 3 — restore dry-run failed