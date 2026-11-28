#!/usr/bin/env pwsh
# install-global.ps1 - Portable installer for the Global Kilo environment.
# Windows 10/11 + PowerShell 5.1 compatible. No ternary, no &&/||, full cmdlet names.
#
# Usage (already inside the cloned repository):
#   .\install-global.ps1
#   .\install-global.ps1 -Profile core-agent -NonInteractive
#   .\install-global.ps1 -DryRun
#
# Usage (single-file, clone from a remote first):
#   .\install-global.ps1 -RepoUrl https://github.com/<you>/global.git
#
# Non-destructive: existing Kilo config, AGENTS.md, skills and commands are never
# deleted. Missing items are added; conflicting AGENTS.md is written to AGENTS.global.md.

param(
    [string]$RepoUrl,
    [string]$InstallDir,
    [ValidateSet('core-agent','web-development','php-laravel','browser-automation','cpanel-deployment','full-environment')]
    [string]$Profile = 'full-environment',
    [switch]$DryRun,
    [switch]$NonInteractive,
    [switch]$SkipVerify
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

function Write-Install {
    param([string]$Level, [string]$Message)
    $ts = (Get-Date -Format "HH:mm:ss")
    $line = "[" + $ts + "] [" + $Level + "] " + $Message
    Write-Host $line
}

# --- 1. Platform / PowerShell checks ---
Write-Install "INFO" "Global Kilo portable installer starting"
if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    Write-Install "ERROR" "This installer targets Windows. Use install-global.sh on Linux/macOS."
    exit 1
}
$psv = $PSVersionTable.PSVersion
$psvMsg = "PowerShell " + $psv.ToString()
Write-Install "INFO" $psvMsg
if ($psv.Major -lt 5) {
    Write-Install "ERROR" "PowerShell 5.1 or newer is required."
    exit 1
}
$osMsg = [System.Environment]::OSVersion.VersionString
Write-Install "INFO" ("OS: " + $osMsg)

# --- 2. Git check ---
$gitCmd = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitCmd) {
    Write-Install "ERROR" "Git is not installed."
    Write-Install "INFO" "Install Git with: winget install Git.Git"
    Write-Install "INFO" "Then re-run this installer."
    exit 1
}
$gitVer = (& git --version 2>&1 | Out-String).Trim()
Write-Install "OK" ("Git: " + $gitVer)

# --- 3. Resolve repository root (clone if RepoUrl supplied and not present) ---
$userHome = $env:USERPROFILE
$root = $PSScriptRoot

if ($RepoUrl) {
    $target = $InstallDir
    if (-not $target) {
        $target = Join-Path $userHome "Documents\GitHub\global"
    }
    $bootstrapProbe = Join-Path $target "bootstrap\bootstrap.ps1"
    if (-not (Test-Path -LiteralPath $bootstrapProbe)) {
        if (Test-Path -LiteralPath $target) {
            $existsMsg = "Target exists but is not a Global repo: " + $target
            Write-Install "ERROR" $existsMsg
            exit 1
        }
        Write-Install "INFO" ("Cloning repository into " + $target)
        $parent = Split-Path -Parent -Path $target
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Force -Path $parent | Out-Null
        }
        & git clone $RepoUrl $target
        if ($LASTEXITCODE -ne 0) {
            Write-Install "ERROR" "git clone failed."
            exit 1
        }
    }
    else {
        $reuseMsg = "Repository already present: " + $target
        Write-Install "OK" $reuseMsg
    }
    $root = $target
}

$bootstrapPath = Join-Path $root "bootstrap\bootstrap.ps1"
if (-not (Test-Path -LiteralPath $bootstrapPath)) {
    $missMsg = "bootstrap.ps1 not found at " + $bootstrapPath
    Write-Install "ERROR" $missMsg
    Write-Install "INFO" "Run this script from inside the global repository, or pass -RepoUrl <url>."
    exit 1
}
$rootMsg = "Repository root: " + $root
Write-Install "OK" $rootMsg

# --- 4. Tool status (report only; never auto-install without approval) ---
$tools = @(
    @{ Name = "node"; Hint = "winget install OpenJS.NodeJS.LTS" }
    @{ Name = "npm";  Hint = "bundled with Node.js" }
    @{ Name = "python"; Hint = "winget install Python.Python.3.12" }
)
foreach ($t in $tools) {
    $cmd = Get-Command $t.Name -ErrorAction SilentlyContinue
    if ($cmd) {
        Write-Install "OK" ($t.Name + " present")
    }
    else {
        $hintMsg = $t.Name + " missing (optional). Install: " + $t.Hint
        Write-Install "WARN" $hintMsg
    }
}

# --- 5. Delegate install to the bootstrap engine ---
$bootstrapArgs = @($bootstrapPath, "install")
if ($Profile -eq "full-environment") {
    $bootstrapArgs += "-Full"
}
else {
    $bootstrapArgs += "-Selective"
    $bootstrapArgs += $Profile
}
if ($NonInteractive) { $bootstrapArgs += "-NonInteractive" }
if ($DryRun) { $bootstrapArgs += "-DryRun" }

$delegateMsg = "Running bootstrap: " + ($bootstrapArgs -join " ")
Write-Install "INFO" $delegateMsg
& powershell -NoProfile -ExecutionPolicy Bypass -File $bootstrapArgs[0] $bootstrapArgs[1..($bootstrapArgs.Count-1)]
$bootExit = $LASTEXITCODE
if ($bootExit -ne 0) {
    Write-Install "ERROR" ("Bootstrap exited with code " + $bootExit)
    exit $bootExit
}
Write-Install "OK" "Bootstrap install completed"

# --- 6. Verify (unless skipped) ---
if (-not $SkipVerify) {
    $verifyPath = Join-Path $root "verify-global.ps1"
    if (Test-Path -LiteralPath $verifyPath) {
        Write-Install "INFO" "Running verification..."
        & powershell -NoProfile -ExecutionPolicy Bypass -File $verifyPath
        $verifyExit = $LASTEXITCODE
        if ($verifyExit -ne 0) {
            Write-Install "WARN" ("Verification reported issues (exit " + $verifyExit + "). See output above.")
            exit $verifyExit
        }
        Write-Install "OK" "Verification passed"
    }
    else {
        Write-Install "WARN" ("verify-global.ps1 not found at " + $verifyPath)
    }
}

Write-Install "OK" "Global Kilo installation finished"
exit 0
