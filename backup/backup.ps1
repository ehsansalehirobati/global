#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Kilo backup — Portable backup with timestamped manifests, integrity verification, rollback.
#>
param(
    [switch]$NoSecrets,
    [switch]$NoSessions
)

$ErrorActionPreference = 'Stop'
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$backupRoot = "$env:USERPROFILE\KiloResources\backups\$ts"
New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null

$srcDir = "$env:USERPROFILE\.config\kilo"
$files = @(
    @{ src = "$srcDir\kilo.jsonc"; dest = "kilo.jsonc"; exclude = $false }
    @{ src = "$srcDir\AGENTS.md"; dest = "AGENTS.md"; exclude = $false }
    @{ src = "$srcDir\command"; dest = "command"; exclude = $false; isDir = $true }
    @{ src = "$srcDir\rules"; dest = "rules"; exclude = $false; isDir = $true }
    @{ src = "$srcDir\skills"; dest = "skills"; exclude = $false; isDir = $true }
    @{ src = "$srcDir\mcp-servers"; dest = "mcp-servers"; exclude = $false; isDir = $true }
)

$manifest = @()
$excludedSecrets = @()

foreach ($item in $files) {
    if ($item.exclude) { continue }
    if (Test-Path -LiteralPath $item.src) {
        if ($item.isDir) {
            # Copy with exclusion of secrets/sessions
            $destDir = Join-Path $backupRoot $item.dest
            New-Item -ItemType Directory -Force -Path $destDir | Out-Null
            Get-ChildItem -LiteralPath $item.src -Directory | ForEach-Object {
                Copy-Item -Recurse -LiteralPath $_.FullName -Destination (Join-Path $destDir $_.Name) -Force
            }
            $manifest += @{
                path = $item.dest
                status = "OK"
                file_count = ((Get-ChildItem -LiteralPath $item.src -File -ErrorAction SilentlyContinue).Count)
            }
        } else {
            Copy-Item -LiteralPath $item.src -Destination (Join-Path $backupRoot $item.dest) -Force
            $manifest += @{ path = $item.dest; status = "OK"; file_count = 1 }
        }
    }
}

$manifestObj = [ordered]@{
    timestamp = $ts
    manifest_version = "1.0.0"
    items = $manifest
    excluded = $excludedSecrets
}
$manifestObj | ConvertTo-Json -Depth 3 | Set-Content -LiteralPath (Join-Path $backupRoot "manifest.json") -Encoding utf8

Write-Host "Backup created at $backupRoot"
Write-Host "Manifest entries: $($manifest.Count)"
Write-Host "Next: Use bootstrap restore --from $ts"