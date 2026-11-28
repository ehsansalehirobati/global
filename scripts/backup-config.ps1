#!/usr/bin/env pwsh
# Kilo backup-config script
# Usage: & backup-config.ps1
# Creates a timestamped backup of the global Kilo config before any edit.
param([switch]$NoMcpServers = $false)

$ErrorActionPreference = 'Stop'
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$backupRoot = "$env:USERPROFILE\KiloResources\backups\$ts"
New-Item -ItemType Directory -Force -Path $backupRoot | Out-Null

Copy-Item -LiteralPath "$env:USERPROFILE\.config\kilo\kilo.jsonc" -Destination (Join-Path $backupRoot ("kilo.jsonc." + $ts + ".bak")) -Force
Copy-Item -LiteralPath "$env:USERPROFILE\.config\kilo\AGENTS.md" -Destination (Join-Path $backupRoot ("AGENTS.md." + $ts + ".bak")) -Force
Copy-Item -Recurse -LiteralPath "$env:USERPROFILE\.config\kilo\command" -Destination (Join-Path $backupRoot ("command." + $ts)) -Force
Copy-Item -Recurse -LiteralPath "$env:USERPROFILE\.config\kilo\rules" -Destination (Join-Path $backupRoot ("rules." + $ts)) -Force
Copy-Item -Recurse -LiteralPath "$env:USERPROFILE\.config\kilo\skills" -Destination (Join-Path $backupRoot ("skills." + $ts)) -Force
if (-not $NoMcpServers) {
    Copy-Item -Recurse -LiteralPath "$env:USERPROFILE\.config\kilo\mcp-servers" -Destination (Join-Path $backupRoot ("mcp-servers." + $ts)) -Force
}
Write-Host "Backup created at $backupRoot"