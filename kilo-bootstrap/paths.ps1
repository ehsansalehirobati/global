#!/usr/bin/env pwsh
# kilo-bootstrap/paths.ps1
# Centralized dynamic path-resolution module for the Global Kilo portability layer.
# PowerShell 5.1 compatible. Dot-source friendly (no module-only exports).
#
# All path resolution is derived from runtime environment variables
# ($env:USERPROFILE, $env:LOCALAPPDATA, $env:APPDATA, $env:TEMP, $env:HOME) and
# the location of this module file (repository root detection).

$ErrorActionPreference = 'Continue'

# --- Discover repository root (location of this module's ancestors) ---
$script:kiloBootstrapDir = (Get-Item -LiteralPath $MyInvocation.MyCommand.Path).DirectoryName
$script:kiloRootDir = (Get-Item -LiteralPath $script:kiloBootstrapDir).Parent.FullName

# --- Discover user home (dynamic, never hardcoded) ---
if ($env:USERPROFILE) {
    $script:userHome = $env:USERPROFILE
} elseif ($env:HOME) {
    $script:userHome = $env:HOME
} else {
    $script:userHome = [System.Environment]::GetFolderPath("UserProfile")
}

# --- Kilo configuration directory (OS-dependent, dynamic) ---
if ([Environment]::OSVersion.Platform -eq [PlatformID]::Win32NT) {
    $script:kiloConfigDir = Join-Path $script:userHome ".config\kilo"
} else {
    $script:kiloConfigDir = Join-Path $script:userHome ".config/kilo"
}

# --- Derived Kilo directories ---
$script:kiloSkillsDir    = Join-Path $script:kiloConfigDir "skills"
$script:kiloCommandsDir  = Join-Path $script:kiloConfigDir "command"
$script:kiloRulesDir     = Join-Path $script:kiloConfigDir "rules"
$script:kiloMcpServersDir= Join-Path $script:kiloConfigDir "mcp-servers"
$script:kiloConfigFile   = Join-Path $script:kiloConfigDir "kilo.jsonc"

# --- Global repository locations ---
$script:globalRepoDir      = $script:kiloRootDir
$script:globalProfilesDir  = Join-Path $script:kiloRootDir "project-profiles"
$script:globalTemplatesDir = Join-Path $script:kiloRootDir "templates"
$script:globalScriptsDir   = Join-Path $script:kiloRootDir "scripts"
$script:globalDocsDir      = Join-Path $script:kiloRootDir "docs"
$script:globalInfraDir     = Join-Path $script:kiloRootDir "infrastructure"

# --- Temporary / cache directories ---
$script:tempDir   = $env:TEMP
$script:cacheDir  = Join-Path $env:TEMP "kilo-cache"
$script:backupDir = Join-Path $script:userHome "KiloResources\backups"

# --- Browser executable discovery (platform-aware) ---
function Get-KiloBrowserExecutable {
    param([string]$BrowserName = "chrome")
    $candidates = @()

    if ([Environment]::OSVersion.Platform -eq [PlatformID]::Win32NT) {
        switch ($BrowserName.ToLower()) {
            "chrome"   { $candidates += "C:\Program Files\Google\Chrome\Application\chrome.exe"; $candidates += "C:\Program Files (x86)\Google\Chrome\Application\chrome.exe" }
            "edge"     { $candidates += "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"; $candidates += "C:\Program Files\Microsoft\Edge\Application\msedge.exe" }
            "chromium" { $candidates += "C:\Program Files\Chromium\Application\chrome.exe" }
        }
    } else {
        $candidates += $BrowserName
        if ($BrowserName -eq "chrome") { $candidates += "google-chrome"; $candidates += "/usr/bin/google-chrome"; $candidates += "/usr/bin/google-chrome-stable" }
        if ($BrowserName -eq "edge")   { $candidates += "microsoft-edge"; $candidates += "edge" }
        if ($BrowserName -eq "chromium") { $candidates += "chromium"; $candidates += "chromium-browser" }
    }

    foreach ($c in $candidates) {
        if (Test-Path -LiteralPath $c -PathType Leaf) { return $c }
    }
    return $null
}

function Get-KiloToolCommand {
    param([string]$ToolName)
    if (Get-Command $ToolName -ErrorAction SilentlyContinue) { return $ToolName }
    return $null
}
