#!/usr/bin/env pwsh
# tests/portability-test.ps1
# Simulates a fresh-machine installation of the Global Kilo environment in an isolated
# temporary user profile, then asserts skills, commands, AGENTS.md, config and ULTRA
# were reproduced. Does NOT touch the real ~/.config/kilo.
#
# PowerShell 5.1 compatible. No ternary, no &&/||, full cmdlet names.

param(
    [string]$TestRoot = "$env:TEMP\kilo-portability-test"
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$passed = 0
$failed = 0
$allResults = New-Object System.Collections.Generic.List[PSObject]

function Assert([string]$Name, [bool]$Condition, [string]$Detail) {
    $status = if ($Condition) { "PASS" } else { "FAIL" }
    $obj = [pscustomobject]@{ name = $Name; status = $status; detail = $Detail }
    $script:allResults.Add($obj) | Out-Null
    if ($Condition) { $script:passed = $script:passed + 1 } else { $script:failed = $script:failed + 1 }
    Write-Host ("[{0}] {1} - {2}" -f $status, $Name, $Detail)
}

# --- Locate repository root from this script's location ---
$repoRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.FullName
$installer = Join-Path $repoRoot "install-global.ps1"
Assert "installer-exists" (Test-Path -LiteralPath $installer) $installer

# --- Prepare isolated fake user profile ---
$fakeHome = Join-Path $TestRoot "fake-user"
if (Test-Path -LiteralPath $fakeHome) {
    Remove-Item -LiteralPath $fakeHome -Recurse -Force
}
New-Item -ItemType Directory -Force -Path $fakeHome | Out-Null
$fakeCfg = Join-Path $fakeHome ".config\kilo"
Assert "fake-home-starts-empty" (-not (Test-Path -LiteralPath $fakeCfg)) $fakeCfg

# --- Run the real installer against the fake profile ---
$savedUserProfile = $env:USERPROFILE
$env:USERPROFILE = $fakeHome
try {
    & powershell -NoProfile -ExecutionPolicy Bypass -File $installer -NonInteractive -Full -SkipVerify
    $installExit = $LASTEXITCODE
}
finally {
    $env:USERPROFILE = $savedUserProfile
}
Assert "installer-exit-zero" ($installExit -eq 0) ("exit code " + $installExit)

# --- Assertions on the freshly installed profile ---
Assert "config-dir-created" (Test-Path -LiteralPath $fakeCfg) $fakeCfg

$vendoredSkills = (Get-ChildItem -LiteralPath (Join-Path $repoRoot "infrastructure\skills") -Directory -ErrorAction SilentlyContinue).Count
$installedSkills = (Get-ChildItem -LiteralPath (Join-Path $fakeCfg "skills") -Directory -ErrorAction SilentlyContinue).Count
Assert "skills-count" ($installedSkills -ge $vendoredSkills) ("installed=" + $installedSkills + " vendored=" + $vendoredSkills)

$vendoredCmds = (Get-ChildItem -LiteralPath (Join-Path $repoRoot "infrastructure\commands") -File -ErrorAction SilentlyContinue).Count
$installedCmds = (Get-ChildItem -LiteralPath (Join-Path $fakeCfg "command") -File -ErrorAction SilentlyContinue).Count
Assert "commands-count" ($installedCmds -ge $vendoredCmds) ("installed=" + $installedCmds + " vendored=" + $vendoredCmds)

Assert "agents-md-installed" (Test-Path -LiteralPath (Join-Path $fakeCfg "AGENTS.md")) "AGENTS.md present"

$cfgFile = Join-Path $fakeCfg "kilo.jsonc"
Assert "config-created" (Test-Path -LiteralPath $cfgFile) $cfgFile
try {
    $cfg = Get-Content -LiteralPath $cfgFile -Raw | ConvertFrom-Json
    $hasProviders = $cfg.PSObject.Properties['provider'] -ne $null
    $mcpNames = @($cfg.mcp.PSObject.Properties.Name)
    Assert "config-has-providers" $hasProviders "provider section present"
    Assert "config-has-mcp" ($mcpNames.Count -ge 5) ("mcp servers: " + ($mcpNames -join ','))
}
catch {
    Assert "config-valid-json" $false $_.Exception.Message
}

Assert "ultra-command" (Test-Path -LiteralPath (Join-Path $fakeCfg "command\ultra.md")) "ultra.md"
Assert "ultra-skill" (Test-Path -LiteralPath (Join-Path $fakeCfg "skills\ultra-engineering\SKILL.md")) "ultra-engineering/SKILL.md"

# --- Idempotency: second run must not duplicate or overwrite ---
$env:USERPROFILE = $fakeHome
try {
    & powershell -NoProfile -ExecutionPolicy Bypass -File $installer -NonInteractive -Full -SkipVerify
    $secondExit = $LASTEXITCODE
}
finally {
    $env:USERPROFILE = $savedUserProfile
}
Assert "idempotent-exit-zero" ($secondExit -eq 0) ("exit code " + $secondExit)
$skillsAfterSecond = (Get-ChildItem -LiteralPath (Join-Path $fakeCfg "skills") -Directory -ErrorAction SilentlyContinue).Count
Assert "idempotent-skills-unchanged" ($skillsAfterSecond -eq $installedSkills) ("before=" + $installedSkills + " after=" + $skillsAfterSecond)

# --- Non-destructive AGENTS.md: existing custom content must survive ---
$agentsDest = Join-Path $fakeCfg "AGENTS.md"
$customContent = "# CUSTOM PROJECT AGENTS`nDO NOT OVERWRITE`n"
Set-Content -LiteralPath $agentsDest -Value $customContent -Encoding utf8
$env:USERPROFILE = $fakeHome
try {
    & powershell -NoProfile -ExecutionPolicy Bypass -File $installer -NonInteractive -Full -SkipVerify
}
finally {
    $env:USERPROFILE = $savedUserProfile
}
$survived = (Get-Content -LiteralPath $agentsDest -Raw) -match 'DO NOT OVERWRITE'
Assert "agents-preserved" $survived "custom AGENTS.md content kept"
Assert "agents-global-written" (Test-Path -LiteralPath (Join-Path $fakeCfg "AGENTS.global.md")) "AGENTS.global.md written for manual merge"

# --- Run verify-global.ps1 against the fake profile ---
$env:USERPROFILE = $fakeHome
try {
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $repoRoot "verify-global.ps1")
    $verifyExit = $LASTEXITCODE
}
finally {
    $env:USERPROFILE = $savedUserProfile
}
Assert "verify-global-pass" ($verifyExit -eq 0) ("exit code " + $verifyExit)

# --- Report ---
Write-Host ""
Write-Host ("PASSED: " + $passed)
Write-Host ("FAILED: " + $failed)
$reportDir = Join-Path $TestRoot "report"
New-Item -ItemType Directory -Force -Path $reportDir | Out-Null
$report = [pscustomobject]@{
    timestamp = (Get-Date -Format "o")
    passed = $passed
    failed = $failed
    fakeHome = $fakeHome
    checks = $allResults
}
$report | ConvertTo-Json -Depth 6 | Out-File -FilePath (Join-Path $reportDir "portability-report.json") -Encoding utf8
Write-Host ("Report written: " + (Join-Path $reportDir "portability-report.json"))

if ($failed -gt 0) { exit 1 }
exit 0
