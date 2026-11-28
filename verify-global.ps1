#!/usr/bin/env pwsh
# verify-global.ps1 - Verify the Global Kilo environment after installation.
# Reports each component as VERIFIED / NOT VERIFIED / BLOCKED and exits non-zero on failure.
# Windows PowerShell 5.1 compatible. No ternary, no &&/||, full cmdlet names.

param(
    [switch]$Json
)

$ErrorActionPreference = 'Continue'
$root = $PSScriptRoot
$userHome = $env:USERPROFILE
$cfgDir = Join-Path $userHome ".config\kilo"
$cfgFile = Join-Path $cfgDir "kilo.jsonc"
$skillsDir = Join-Path $cfgDir "skills"
$cmdsDir = Join-Path $cfgDir "command"
$agentsFile = Join-Path $cfgDir "AGENTS.md"

$results = New-Object System.Collections.Generic.List[PSObject]
$failCount = 0

function Get-ToolPath {
    param([string]$Name)
    $cmd = Get-Command $Name -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $localBin = Join-Path $userHome ".local\bin\$Name.exe"
    if (Test-Path -LiteralPath $localBin) { return $localBin }
    $wingetLinks = Join-Path $env:LOCALAPPDATA "Microsoft\WinGet\Links\$Name.exe"
    if (Test-Path -LiteralPath $wingetLinks) { return $wingetLinks }
    return $null
}

function Add-Result {
    param([string]$Component, [string]$Status, [string]$Detail)
    $obj = [pscustomobject]@{ component = $Component; status = $Status; detail = $Detail }
    $script:results.Add($obj)
    if ($Status -eq "NOT VERIFIED" -or $Status -eq "FAIL") { $script:failCount = $script:failCount + 1 }
    $line = "[{0}] {1} - {2}" -f $Status, $Component, $Detail
    Write-Host $line
}

# --- Config ---
if (Test-Path -LiteralPath $cfgFile) {
    try {
        $null = Get-Content -LiteralPath $cfgFile -Raw | ConvertFrom-Json
        Add-Result "kilo.jsonc" "VERIFIED" ("valid JSON at " + $cfgFile)
    }
    catch {
        Add-Result "kilo.jsonc" "NOT VERIFIED" ("invalid JSON: " + $_.Exception.Message)
    }
}
else {
    Add-Result "kilo.jsonc" "NOT VERIFIED" ("missing: " + $cfgFile)
}

# --- Skills (expect at least as many as vendored) ---
$vendoredSkills = 0
$infraSkills = Join-Path $root "infrastructure\skills"
if (Test-Path -LiteralPath $infraSkills) {
    $vendoredSkills = (Get-ChildItem -LiteralPath $infraSkills -Directory -ErrorAction SilentlyContinue).Count
}
$installedSkills = 0
if (Test-Path -LiteralPath $skillsDir) {
    $installedSkills = (Get-ChildItem -LiteralPath $skillsDir -Directory -ErrorAction SilentlyContinue).Count
}
if ($vendoredSkills -gt 0 -and $installedSkills -ge $vendoredSkills) {
    Add-Result "skills" "VERIFIED" ("installed=" + $installedSkills + " vendored=" + $vendoredSkills)
}
elseif ($installedSkills -gt 0) {
    Add-Result "skills" "NOT VERIFIED" ("installed=" + $installedSkills + " vendored=" + $vendoredSkills + " (incomplete)")
}
else {
    Add-Result "skills" "NOT VERIFIED" ("none installed at " + $skillsDir)
}

# --- Commands ---
$vendoredCmds = 0
$infraCmds = Join-Path $root "infrastructure\commands"
if (Test-Path -LiteralPath $infraCmds) {
    $vendoredCmds = (Get-ChildItem -LiteralPath $infraCmds -File -ErrorAction SilentlyContinue).Count
}
$installedCmds = 0
if (Test-Path -LiteralPath $cmdsDir) {
    $installedCmds = (Get-ChildItem -LiteralPath $cmdsDir -File -ErrorAction SilentlyContinue).Count
}
if ($vendoredCmds -gt 0 -and $installedCmds -ge $vendoredCmds) {
    Add-Result "commands" "VERIFIED" ("installed=" + $installedCmds + " vendored=" + $vendoredCmds)
}
elseif ($installedCmds -gt 0) {
    Add-Result "commands" "NOT VERIFIED" ("installed=" + $installedCmds + " vendored=" + $vendoredCmds + " (incomplete)")
}
else {
    Add-Result "commands" "NOT VERIFIED" ("none installed at " + $cmdsDir)
}

# --- AGENTS.md ---
if (Test-Path -LiteralPath $agentsFile) {
    $len = (Get-Item -LiteralPath $agentsFile).Length
    Add-Result "AGENTS.md" "VERIFIED" ("present (" + $len + " bytes)")
}
else {
    Add-Result "AGENTS.md" "NOT VERIFIED" ("missing: " + $agentsFile)
}

# --- ULTRA command + skill ---
$ultraCmd = Join-Path $cmdsDir "ultra.md"
if (Test-Path -LiteralPath $ultraCmd) {
    Add-Result "ULTRA command" "VERIFIED" $ultraCmd
}
else {
    Add-Result "ULTRA command" "NOT VERIFIED" "missing ultra.md"
}
$ultraSkill = Join-Path $skillsDir "ultra-engineering\SKILL.md"
if (Test-Path -LiteralPath $ultraSkill) {
    Add-Result "ULTRA skill" "VERIFIED" $ultraSkill
}
else {
    Add-Result "ULTRA skill" "NOT VERIFIED" "missing ultra-engineering/SKILL.md"
}

# --- Required tools ---
$reqTools = @("git", "node", "npm")
foreach ($t in $reqTools) {
    $tp = Get-ToolPath $t
    if ($tp) {
        Add-Result ("tool:" + $t) "VERIFIED" $tp
    }
    else {
        Add-Result ("tool:" + $t) "NOT VERIFIED" "missing"
    }
}
$optTools = @("python", "php", "composer", "docker", "bsk")
foreach ($t in $optTools) {
    $tp = Get-ToolPath $t
    if ($tp) {
        Add-Result ("tool:" + $t) "VERIFIED" ($tp + " (optional)")
    }
    else {
        Add-Result ("tool:" + $t) "OPTIONAL-MISSING" "not installed (optional)"
    }
}

# --- MCP servers declared ---
if (Test-Path -LiteralPath $cfgFile) {
    try {
        $cfg = Get-Content -LiteralPath $cfgFile -Raw | ConvertFrom-Json
        if ($cfg.PSObject.Properties['mcp']) {
            $names = @($cfg.mcp.PSObject.Properties.Name)
            $mcpMsg = "declared: " + ($names -join ", ")
            Add-Result "MCP servers" "VERIFIED" $mcpMsg
        }
        else {
            Add-Result "MCP servers" "NOT VERIFIED" "no mcp section in kilo.jsonc"
        }
    }
    catch {
        Add-Result "MCP servers" "NOT VERIFIED" "config unreadable"
    }
}

# --- Repository assets ---
$profilesDir = Join-Path $root "project-profiles"
$profilesCount = 0
if (Test-Path -LiteralPath $profilesDir) {
    $profilesCount = (Get-ChildItem -LiteralPath $profilesDir -File -ErrorAction SilentlyContinue).Count
}
if ($profilesCount -gt 0) {
    Add-Result "project-profiles" "VERIFIED" ($profilesCount.ToString() + " profiles")
}
else {
    Add-Result "project-profiles" "NOT VERIFIED" "none found"
}

# --- Credentials (cannot be auto-verified) ---
Add-Result "credentials" "BLOCKED" "API keys / OAuth / browser sessions must be configured manually per machine"

# --- Summary ---
$summary = "Summary: " + $results.Count + " checks, " + $failCount + " failed"
Write-Host ""
Write-Host $summary

if ($Json) {
    $out = [pscustomobject]@{ root = $root; failCount = $failCount; results = $results }
    $out | ConvertTo-Json -Depth 6
}

if ($failCount -gt 0) { exit 1 }
exit 0
