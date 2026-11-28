#!/usr/bin/env pwsh
# Kilo bootstrap-project script
# Usage: & bootstrap-project.ps1 -ProjectName "MyProject"
param(
    [Parameter(Mandatory=$true)]
    [string]$ProjectName,

    [string]$GlobalConfig = "$env:USERPROFILE\.config\kilo",
    [string]$GlobalWorkspace = "$env:USERPROFILE\Documents\GitHub\global",
    [switch]$Overwrite = $false
)

$ErrorActionPreference = 'Stop'
$projectRoot = Get-Location

function Write-Status([string]$msg) { Write-Host "[bootstrap] $msg" }

try {
    # 1. Ensure project root writable
    if (!(Test-Path -LiteralPath $projectRoot.Path)) { throw "Project root not writable: $($projectRoot.Path)" }

    # 2. Copy global config
    $cfgDest = Join-Path $projectRoot.Path "kilo.jsonc"
    if (Test-Path -LiteralPath $cfgDest -PathType Leaf -ErrorAction SilentlyContinue -ErrorVariable $ignored) {
        if ($Overwrite) { Remove-Item -LiteralPath $cfgDest -Force }
        else { throw "kilo.jsonc already exists in project root. Use -Overwrite to replace." }
    }
    Copy-Item -LiteralPath (Join-Path $GlobalConfig "kilo.jsonc") -Destination $cfgDest -Force
    Write-Status "Copied kilo.jsonc"

    $agDest = Join-Path $projectRoot.Path "AGENTS.md"
    Copy-Item -LiteralPath (Join-Path $GlobalConfig "AGENTS.md") -Destination $agDest -Force
    Write-Status "Copied AGENTS.md"

    # 3. Copy skills
    $skillsDest = Join-Path $projectRoot.Path "skills"
    New-Item -ItemType Directory -Force -Path $skillsDest | Out-Null
    Get-ChildItem -LiteralPath (Join-Path $GlobalConfig "skills") -Directory | ForEach-Object {
        $src = Join-Path $_.FullName "SKILL.md"
        if (Test-Path -LiteralPath $src) {
            $destDir = Join-Path $skillsDest $_.Name
            New-Item -ItemType Directory -Force -Path $destDir | Out-Null
            Copy-Item -LiteralPath $src -Destination $destDir -Force
        }
    }
    Write-Status "Copied skills library"

    # 4. Copy project-context template
    $ctxDest = Join-Path $projectRoot.Path "project-context"
    New-Item -ItemType Directory -Force -Path $ctxDest | Out-Null
    Copy-Item -Recurse -LiteralPath "$GlobalWorkspace\infrastructure\project-context\*" -Destination $ctxDest | Out-Null
    Write-Status "Copied project-context template"

    # 5. Write MIGRATION_CHANGELOG.md header
    $changelog = Join-Path $projectRoot.Path "MIGRATION_CHANGELOG.md"
    $ts = Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ"
    Set-Content -LiteralPath $changelog -Value ([string]::Format("## Migration & Change Log - Project `{0}`{1}", $ProjectName, [environment]::NewLine))
    Add-Content -LiteralPath $changelog -Value ([string]::Format("| Date | Change | File(s) | Status |{0}| --- | --- | --- | --- |{0}| {1} | bootstrap init | kilo.jsonc, AGENTS.md, skills/, project-context/ | COMPLETE |{0}", [environment]::NewLine, $ts))
    Write-Status "Wrote MIGRATION_CHANGELOG.md header"

    # 6. Report
    Write-Status "Bootstrap complete for $ProjectName"
    Write-Status "Next: run audit-project, then bootstrap-project (validation suite)"
    exit 0
}
catch {
    Write-Error $_.Exception.Message
    exit 1
}