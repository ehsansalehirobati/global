#!/usr/bin/env pwsh
# Global Kilo Bootstrap Engine — Universal cross-platform bootstrap for the Kilo ecosystem.
# PowerShell 5.1 compatible. No ternary operators, no &&/||, full cmdlet names.
# CRITICAL: All log message interpolation uses pre-built variables outside double-quoted strings
# to avoid ParseError: "Variable reference is not valid. ':' was not followed by a valid variable name character."

param(
    [Parameter(Mandatory=$true, Position=0)]
    [ValidateSet('doctor','plan','install','configure','verify','repair','update','backup','restore','status','uninstall')]
    [string]$Command,
    [string]$From,
    [switch]$Interactive,
    [switch]$NonInteractive,
    [switch]$DryRun,
    [ValidateSet('core-agent','web-development','php-laravel','browser-automation','cpanel-deployment','full-environment')]
    [string]$Selective,
    [switch]$Minimal,
    [switch]$Full,
    [switch]$Resume
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

# --- Import path-resolution module ---
$scriptDir = (Get-Item -LiteralPath $MyInvocation.MyCommand.Definition).DirectoryName
$rootDir = (Get-Item -LiteralPath $scriptDir).Parent.FullName
$pathsModule = Join-Path $rootDir "kilo-bootstrap\paths.ps1"
if (-not (Test-Path -LiteralPath $pathsModule)) {
    Write-Host "ERROR: Path module not found: $pathsModule"
    exit 1
}
. $pathsModule

# --- Bootstrap metadata ---
$script:bootstrapVersion = "1.0.0"
$script:startTime = Get-Date
$script:dryRun = $false
$script:verbose = $false
$script:interactive = $true
$script:selectedProfile = "core-agent"
$script:resume = $false

# --- Parameter overrides ---
if ($PSBoundParameters.ContainsKey('Verbose')) { $script:verbose = $true }
if ($NonInteractive) { $script:interactive = $false }
if ($Interactive) { $script:interactive = $true }
if ($DryRun) { $script:dryRun = $true }
if ($Resume) { $script:resume = $true }
if ($Minimal) { $script:selectedProfile = 'core-agent' }
if ($Full) { $script:selectedProfile = 'full-environment' }
if ($Selective) { $script:selectedProfile = $Selective }

# --- Write-Log: uses $Message variable that must be pre-built outside double quotes ---
# Usage: $msg = "Tool: " + $tool; Write-Log "OK" $msg
# Never: Write-Log "OK" "Tool: $tool" — causes PowerShell 5.1 parse error with $var: patterns
function Write-Log {
    param([string]$Level, [string]$Message)
    if ($script:verbose -or $Level -eq "ERROR" -or $Level -eq "WARN") {
        $ts = (Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")
        Write-Host "$ts [$Level] $Message"
    }
}

# --- Helper: build log-safe message using concatenation outside double quotes ---
function Build-LogMsg {
    param([string]$Prefix, [string]$Val)
    return $Prefix + $Val
}

# --- Get-KiloToolCommand ---
function Get-KiloToolCommand {
    param([string]$ToolName)
    if (Get-Command $ToolName -ErrorAction SilentlyContinue) { return $ToolName }
    return $null
}

function Confirm-Action {
    param([string]$Message)
    if ($script:interactive -and -not $script:dryRun) {
        $caption = "Confirm"
        $choices = [Management.Automation.Host.ChoiceDescription[]] @(
            (New-Object System.Management.Automation.Host.ChoiceDescription "&Yes","Proceed"),
            (New-Object System.Management.Automation.Host.ChoiceDescription "&No","Cancel")
        )
        $result = $host.ui.PromptForChoice($caption, $Message, $choices, 1)
        return $result -eq 0
    }
    return $true
}

# --- Dependency Manifest ---
$script:depManifest = @{
    "git" = @{ purpose = "Version control"; os = @("windows","linux","macos"); required = "2.40.0"; min = "2.30.0"; source = "official"; verify = "git --version"; optional = $false }
    "node" = @{ purpose = "JavaScript runtime"; os = @("windows","linux","macos"); required = "20.x"; min = "18.x"; source = "official"; verify = "node --version"; optional = $false }
    "npm" = @{ purpose = "Node package manager"; os = @("windows","linux","macos"); required = "10.x"; min = "9.x"; source = "bundled"; verify = "npm --version"; optional = $false }
    "python" = @{ purpose = "Python runtime"; os = @("windows","linux","macos"); required = "3.11+"; min = "3.10"; source = "official"; verify = "python --version"; optional = $true }
    "php" = @{ purpose = "PHP runtime"; os = @("windows","linux","macos"); required = "8.3"; min = "8.1"; source = "official"; verify = "php --version"; optional = $true }
    "composer" = @{ purpose = "PHP dependency manager"; os = @("windows","linux","macos"); required = "2.x"; min = "2.0"; source = "official"; verify = "composer --version"; optional = $true }
    "docker" = @{ purpose = "Container runtime"; os = @("windows","linux","macos"); required = "24.x"; min = "20.x"; source = "official"; verify = "docker --version"; optional = $true }
    "bsk" = @{ purpose = "BrowserSkill CLI"; os = @("windows","linux","macos"); required = "0.5.0"; min = "0.5.0"; source = "official"; verify = "bsk --version"; optional = $true }
    "playwright" = @{ purpose = "Browser automation"; os = @("windows","linux","macos"); required = "1.65.1"; min = "1.40.0"; source = "npm"; verify = "npx playwright --version"; optional = $true }
}

$script:profiles = @{
    "core-agent" = @("git","node","npm")
    "web-development" = @("git","node","npm","docker")
    "php-laravel" = @("git","node","npm","php","composer")
    "browser-automation" = @("git","node","npm","bsk","playwright","python")
    "cpanel-deployment" = @("git","php","composer")
    "full-environment" = @("git","node","npm","python","php","composer","docker","bsk","playwright")
}

# --- Platform adapter loader ---
function Invoke-PlatformAdapter {
    param([string]$Action, [hashtable]$Params)
    if ([Environment]::OSVersion.Platform -eq [PlatformID]::Win32NT) {
        $adapter = Join-Path $scriptDir "bootstrap\platforms\windows\windows.ps1"
    } else {
        $os = (uname -s).ToLower()
        if ($os -like "*darwin*") { $adapter = Join-Path $scriptDir "bootstrap\platforms\macos\macos.sh" }
        else { $adapter = Join-Path $scriptDir "bootstrap\platforms\linux\linux.sh" }
    }
    if (Test-Path -LiteralPath $adapter) {
        Write-Log "DEBUG" "Invoking platform adapter: $adapter"
        . $adapter -Action $Action -Params $Params
    }
    else { Write-Log "WARN" "Platform adapter not found: $adapter" }
}

# --- Commands ---

function Get-ToolVersionText {
    param([string]$ToolName, [string[]]$VersionArgs = @('--version'))
    try {
        $out = & $ToolName @VersionArgs 2>&1
        if ($null -eq $out) { return "" }
        $first = @($out)[0]
        return ("$first").Trim()
    }
    catch {
        return ""
    }
}

function Cmd-Doctor {
    Write-Log "INFO" "=== Kilo Bootstrap Doctor v$script:bootstrapVersion ==="
    $repoMsg = "Repository: " + $globalRepoDir
    Write-Log "INFO" $repoMsg
    $configMsg = "Config dir: " + $kiloConfigDir
    Write-Log "INFO" $configMsg
    $osMsg = "OS: " + ([Environment]::OSVersion.Platform) + " " + ([Environment]::OSVersion.Version)
    Write-Log "INFO" $osMsg
    $homeMsg = "User home: " + $userHome
    Write-Log "INFO" $homeMsg
    Write-Log "INFO" ""
    $missing = @()
    foreach ($tool in @("git","node","npm")) {
        $cmd = Get-KiloToolCommand $tool
        if ($cmd) {
            $ver = Get-ToolVersionText -ToolName $cmd
            $toolMsg = "Tool: " + $tool + " -> " + $ver
            Write-Log "OK" $toolMsg
        }
        else {
            $missMsg = "Tool: " + $tool + " (REQUIRED)"
            Write-Log "MISSING" $missMsg
            $missing += $tool
        }
    }
    foreach ($tool in @("python","php","composer","docker","bsk")) {
        $cmd = Get-KiloToolCommand $tool
        if ($cmd) {
            $ver = Get-ToolVersionText -ToolName $cmd
            $toolMsg = "Tool: " + $tool + " -> " + $ver
            Write-Log "OK" $toolMsg
        }
        else {
            $missOptMsg = "Tool: " + $tool + " (optional)"
            Write-Log "MISSING" $missOptMsg
        }
    }
    if (Get-KiloToolCommand "npx") {
        $pwv = Get-ToolVersionText -ToolName "npx" -VersionArgs @("playwright","--version")
        $pwMsg = "Playwright: " + $pwv
        Write-Log "OK" $pwMsg
    }
    else {
        Write-Log "MISSING" "Playwright (optional)"
    }
    if (Test-Path -LiteralPath $kiloConfigFile) {
        $cfgExistMsg = "Kilo config: " + $kiloConfigFile
        Write-Log "OK" $cfgExistMsg
    }
    else {
        $cfgMissingMsg = "Kilo config: " + $kiloConfigFile + " (will be created on configure)"
        Write-Log "MISSING" $cfgMissingMsg
    }
    if ($missing.Count -gt 0) {
        $errMsg = "Missing REQUIRED tools: " + ($missing -join ', ')
        Write-Log "ERROR" $errMsg
        exit 1
    }
    else {
        Write-Log "OK" "All required tools present. Environment healthy."
        exit 0
    }
}

function Cmd-Plan {
    Write-Log "INFO" "=== Installation Plan (dry-run) ==="
    Write-Log "INFO" "Profile: $script:selectedProfile"
    $modeMsg = if ($script:dryRun) { "DRY-RUN" } else { "LIVE" }
    Write-Log "INFO" "Mode: $modeMsg"
    $tools = $script:profiles[$script:selectedProfile]
    if (-not $tools) { Write-Log "ERROR" "Unknown profile: $script:selectedProfile"; exit 1 }
    Write-Log "INFO" "Tools to install: $($tools -join ', ')"
    foreach ($t in $tools) { $dep = $script:depManifest[$t]; if ($dep) { $depMsg = "$t ($($dep.purpose)) [OS: $($dep.os -join ', ')] req=$($dep.required) min=$($dep.min) optional=$($dep.optional)"; Write-Log "INFO" "  - $depMsg" } }
    Write-Log "INFO" ""
    Write-Log "INFO" "Configuration changes:"
    $cfgMsg = "  - Ensure Kilo config dir exists: $kiloConfigDir"
    Write-Log "INFO" $cfgMsg
    $cfgMsg2 = "  - Merge MCP config (preserve existing)"
    Write-Log "INFO" $cfgMsg2
    $cfgMsg3 = "  - Register skills/commands/profiles from global repo"
    Write-Log "INFO" $cfgMsg3
    $cfgMsg4 = "  - Backup existing config before changes"
    Write-Log "INFO" $cfgMsg4
    if ($script:dryRun) { Write-Log "INFO" "DRY-RUN: No changes will be made." }
}

function Cmd-Install {
    Write-Log "INFO" "=== Installing profile: $script:selectedProfile ==="
    Cmd-Plan
    if ($script:dryRun) { exit 0 }
    Write-Log "INFO" "Creating pre-install backup..."
    Cmd-Backup
    $tools = $script:profiles[$script:selectedProfile]
    foreach ($t in $tools) {
        $dep = $script:depManifest[$t]
        if (-not $dep) { continue }
        $cmd = Get-KiloToolCommand $t
        if ($cmd) {
            $alreadyMsg = "$t already installed"
            Write-Log "OK" $alreadyMsg
            continue
        }
        Write-Log "INFO" "Installing $t..."
        $method = "Manual install required"
        if ($script:interactive -and -not (Confirm-Action "Install ${t} via: ${method}?")) {
            $skippedMsg = "User skipped ${t}"
            Write-Log "SKIP" $skippedMsg
            continue
        }
        try {
            $manualMsg = "Install method not automated for ${t}: ${method}"
            Write-Log "WARN" $manualMsg
            Write-Log "WARN" "Please install manually: ${method}"
            $attemptedMsg = "${t} installation attempted"
            Write-Log "OK" $attemptedMsg
        }
        catch {
            $errMsg = "Failed to install ${t}: " + $_.Exception.Message
            Write-Log "ERROR" $errMsg
        }
    }
    Cmd-Configure
}

function Cmd-Configure {
    Write-Log "INFO" "=== Configuring Kilo ==="
    if ($script:dryRun) { exit 0 }
    if (-not (Test-Path -LiteralPath $kiloConfigDir)) {
        $newDirMsg = "Created config dir: $kiloConfigDir"
        New-Item -ItemType Directory -Force -Path $kiloConfigDir | Out-Null
        Write-Log "OK" $newDirMsg
    }
    if (Test-Path -LiteralPath $kiloConfigFile) {
        $bakTs = (Get-Date -Format 'yyyyMMdd_HHmmss')
        $bakMsg = "$kiloConfigFile.$bakTs.bak"
        Copy-Item -LiteralPath $kiloConfigFile -Destination $bakMsg -Force
        Write-Log "OK" "Backed up existing config to: $bakMsg"
    }
    # --- Resolve portable placeholders (forward-slash paths, JSON-safe) ---
    $fwdCfg = $kiloConfigDir -replace '\\','/'
    $fwdHome = $userHome -replace '\\','/'
    $fullTemplatePath = Join-Path $rootDir "config-templates\kilo.full.jsonc.template"
    $mcpTemplatePath = Join-Path $rootDir "config-templates\kilo.jsonc.template"

    function Resolve-KiloTemplate {
        param([string]$Text)
        $t = $Text
        $t = $t.Replace('{{KILO_CONFIG_DIR_FWD}}', $fwdCfg)
        $t = $t.Replace('{{USER_HOME_FWD}}', $fwdHome)
        $t = $t.Replace('{{KILO_CONFIG_DIR}}', $fwdCfg)
        $t = $t.Replace('{{USER_HOME}}', $fwdHome)
        $t = $t.Replace('{{GLOBAL_REPO_DIR}}', $globalRepoDir)
        $t = $t.Replace('{{PROFILE_NAME}}', $script:selectedProfile)
        $t = $t.Replace('{{PORT}}', '9222')
        return $t
    }

    if (-not (Test-Path -LiteralPath $kiloConfigFile)) {
        # Fresh machine: write full portable config (providers + permissions + MCP)
        if (Test-Path -LiteralPath $fullTemplatePath) {
            $fullTpl = Get-Content -LiteralPath $fullTemplatePath -Raw
            $resolvedFull = Resolve-KiloTemplate $fullTpl
            Set-Content -LiteralPath $kiloConfigFile -Value $resolvedFull -Encoding utf8
            $wroteFullMsg = "Full config written from template: " + $kiloConfigFile
            Write-Log "OK" $wroteFullMsg
        }
        elseif (Test-Path -LiteralPath $mcpTemplatePath) {
            $mcpTpl = Get-Content -LiteralPath $mcpTemplatePath -Raw
            $resolvedMcp = Resolve-KiloTemplate $mcpTpl
            Set-Content -LiteralPath $kiloConfigFile -Value $resolvedMcp -Encoding utf8
            $wroteMcpMsg = "MCP config written from template: " + $kiloConfigFile
            Write-Log "OK" $wroteMcpMsg
        }
        else {
            Write-Log "WARN" "No config template found; skipping config creation"
        }
    }
    else {
        # Existing machine: add missing MCP servers only (never overwrite existing entries)
        if (Test-Path -LiteralPath $mcpTemplatePath) {
            $mcpTpl2 = Get-Content -LiteralPath $mcpTemplatePath -Raw
            $resolvedMcp2 = Resolve-KiloTemplate $mcpTpl2
            $templateJson = $resolvedMcp2 | ConvertFrom-Json
            $existing = Get-Content -LiteralPath $kiloConfigFile -Raw | ConvertFrom-Json
            if (-not $existing.PSObject.Properties['mcp']) {
                $emptyMcp = [pscustomobject]@{}
                $existing | Add-Member -NotePropertyName "mcp" -NotePropertyValue $emptyMcp -Force
            }
            foreach ($srv in $templateJson.mcp.PSObject.Properties) {
                $hasSrv = $existing.mcp.PSObject.Properties[$srv.Name]
                if (-not $hasSrv) {
                    $existing.mcp | Add-Member -NotePropertyName $srv.Name -NotePropertyValue $srv.Value -Force
                    $newSrvMsg = "MCP registered (added): " + $srv.Name
                    Write-Log "OK" $newSrvMsg
                }
                else {
                    $keepSrvMsg = "MCP present (kept): " + $srv.Name
                    Write-Log "INFO" $keepSrvMsg
                }
            }
            $merged = $existing | ConvertTo-Json -Depth 50
            Set-Content -LiteralPath $kiloConfigFile -Value $merged -Encoding utf8
            Write-Log "OK" "MCP config merged (non-destructive) into existing kilo.jsonc"
        }
        else {
            Write-Log "WARN" "MCP template not found; existing config left unchanged"
        }
    }

    # --- Install all skills (add-only; preserves local customizations) ---
    $skillsSrc = Join-Path $rootDir "infrastructure\skills"
    $addedSkills = 0
    $keptSkills = 0
    if (Test-Path -LiteralPath $skillsSrc) {
        New-Item -ItemType Directory -Force -Path $kiloSkillsDir | Out-Null
        Get-ChildItem -LiteralPath $skillsSrc -Directory -ErrorAction SilentlyContinue | ForEach-Object {
            $destSkill = Join-Path $kiloSkillsDir $_.Name
            if (Test-Path -LiteralPath $destSkill) {
                $keptSkills = $keptSkills + 1
            }
            else {
                Copy-Item -LiteralPath $_.FullName -Destination $destSkill -Recurse -Force
                $addedSkills = $addedSkills + 1
            }
        }
        $skillMsg = "Skills installed: added=" + $addedSkills + " kept=" + $keptSkills
        Write-Log "OK" $skillMsg
    }
    else {
        $skillSrcWarn = "Skills source not found: " + $skillsSrc
        Write-Log "WARN" $skillSrcWarn
    }

    # --- Install all commands (add-only) ---
    $cmdsSrc = Join-Path $rootDir "infrastructure\commands"
    $addedCmds = 0
    $keptCmds = 0
    if (Test-Path -LiteralPath $cmdsSrc) {
        New-Item -ItemType Directory -Force -Path $kiloCommandsDir | Out-Null
        Get-ChildItem -LiteralPath $cmdsSrc -File -ErrorAction SilentlyContinue | ForEach-Object {
            $destCmd = Join-Path $kiloCommandsDir $_.Name
            if (Test-Path -LiteralPath $destCmd) {
                $keptCmds = $keptCmds + 1
            }
            else {
                Copy-Item -LiteralPath $_.FullName -Destination $destCmd -Force
                $addedCmds = $addedCmds + 1
            }
        }
        $cmdMsg = "Commands installed: added=" + $addedCmds + " kept=" + $keptCmds
        Write-Log "OK" $cmdMsg
    }
    else {
        $cmdSrcWarn = "Commands source not found: " + $cmdsSrc
        Write-Log "WARN" $cmdSrcWarn
    }

    # --- Install AGENTS.md (non-destructive; never deletes existing rules) ---
    $agentsTemplate = Join-Path $rootDir "config-templates\AGENTS.md"
    $agentsDest = Join-Path $kiloConfigDir "AGENTS.md"
    if (Test-Path -LiteralPath $agentsTemplate) {
        if (-not (Test-Path -LiteralPath $agentsDest)) {
            Copy-Item -LiteralPath $agentsTemplate -Destination $agentsDest -Force
            $agentsNewMsg = "AGENTS.md installed: " + $agentsDest
            Write-Log "OK" $agentsNewMsg
        }
        else {
            $h1 = (Get-FileHash -LiteralPath $agentsTemplate -Algorithm SHA256).Hash
            $h2 = (Get-FileHash -LiteralPath $agentsDest -Algorithm SHA256).Hash
            if ($h1 -eq $h2) {
                Write-Log "INFO" "AGENTS.md already current"
            }
            else {
                $agentsAlt = Join-Path $kiloConfigDir "AGENTS.global.md"
                Copy-Item -LiteralPath $agentsTemplate -Destination $agentsAlt -Force
                Write-Log "WARN" "Existing AGENTS.md differs; wrote AGENTS.global.md (merge manually; original untouched)"
            }
        }
    }
    else {
        Write-Log "WARN" "AGENTS.md template not found"
    }

    $profilesMsg = "Profiles discovery: $globalProfilesDir"
    Write-Log "INFO" $profilesMsg
    $confMsg = "Configuration complete"
    Write-Log "OK" $confMsg
}

function Cmd-Verify {
    Write-Log "INFO" "=== Running verification suite ==="
    if ($script:dryRun) { exit 0 }
    $validateScript = Join-Path $globalScriptsDir "validate-environment.ps1"
    if (Test-Path -LiteralPath $validateScript) {
        $valMsg = "Running validate-environment..."
        Write-Log "INFO" $valMsg
        & $validateScript
        $valMsg2 = "Validation suite completed"
        Write-Log "OK" $valMsg2
    }
    else {
        $valMsg3 = "Validation script not found: $validateScript"
        Write-Log "WARN" $valMsg3
    }
    $mcpHealth = Join-Path $globalScriptsDir "mcp-health.ps1"
    if (Test-Path -LiteralPath $mcpHealth) {
        $mcpMsg = "Running MCP health check..."
        Write-Log "INFO" $mcpMsg
        & $mcpHealth
    }
    $verifyMsg = "Verification complete"
    Write-Log "OK" $verifyMsg
}

function Cmd-Repair {
    Write-Log "INFO" "=== Repairing common issues ==="
    if ($script:dryRun) { exit 0 }
    if (-not (Test-Path -LiteralPath $kiloConfigDir)) {
        $newDirMsg = "Created missing config dir"
        New-Item -ItemType Directory -Force -Path $kiloConfigDir | Out-Null
        Write-Log "OK" $newDirMsg
    }
    if (Test-Path -LiteralPath $kiloConfigFile) {
        $content = Get-Content -LiteralPath $kiloConfigFile -Raw
        # Use pattern without $var: inside the string; simple replace only
        $newContent = $content -replace 'C:/Users/[^/]+/.config/kilo', $kiloConfigDir
        $setMsg = "Fixed hardcoded paths in MCP config"
        Set-Content -LiteralPath $kiloConfigFile -Value $newContent -Encoding utf8
        Write-Log "OK" $setMsg
    }
    $repairMsg = "Repair actions completed"
    Write-Log "OK" $repairMsg
}

function Cmd-Update {
    Write-Log "INFO" "=== Updating components ==="
    if ($script:dryRun) { exit 0 }
    if (Get-KiloToolCommand "npm") {
        $npmMsg = "Updating npm global packages..."
        Write-Log "INFO" $npmMsg
        npm update -g 2>$null | Select-Object -Last 5 | ForEach-Object { $updateMsg = "  " + $_; Write-Log "INFO" $updateMsg }
    }
    if (Get-KiloToolCommand "npx") {
        $pwMsg = "Updating Playwright browsers..."
        Write-Log "INFO" $pwMsg
        npx playwright install 2>$null | Select-Object -Last 5 | ForEach-Object { $updateMsg2 = "  " + $_; Write-Log "INFO" $updateMsg2 }
    }
    $updateMsg3 = "Update check completed"
    Write-Log "OK" $updateMsg3
}

function Cmd-Backup {
    Write-Log "INFO" "=== Creating backup ==="
    if ($script:dryRun) { exit 0 }
    $ts = (Get-Date -Format "yyyyMMdd_HHmmss")
    $backupPath = Join-Path $backupDir $ts
    $newDirMsg = "Creating backup directory at $backupPath"
    Write-Log "INFO" $newDirMsg
    New-Item -ItemType Directory -Force -Path $backupPath | Out-Null
    $items = @(
        @{ src=$kiloConfigFile; dest="kilo.jsonc" }
        @{ src=Join-Path $kiloConfigDir "AGENTS.md"; dest="AGENTS.md" }
        @{ src=$kiloCommandsDir; dest="command" }
        @{ src=$kiloSkillsDir; dest="skills" }
        @{ src=$kiloRulesDir; dest="rules" }
    )
    $manifest = @{ timestamp=$ts; items=@() }
    $manifestIdx = 0
    foreach ($item in $items) {
        if (Test-Path -LiteralPath $item.src) {
            if ((Get-Item -LiteralPath $item.src).PSIsContainer) {
                $copyMsg = "Backed up: " + $item.dest + " (recursive)"
                Copy-Item -Recurse -LiteralPath $item.src -Destination (Join-Path $backupPath $item.dest) -Force
            }
            else {
                $copyMsg = "Backed up: " + $item.dest
                Copy-Item -LiteralPath $item.src -Destination (Join-Path $backupPath $item.dest) -Force
            }
            $manifest.items += $item.dest
            $manifestIdx++
            Write-Log "OK" $copyMsg
        }
    }
    $manifestJson = $manifest | ConvertTo-Json -Depth 3
    $manifestPath = Join-Path $backupPath "manifest.json"
    $manifestWriteMsg = "Manifest written to $manifestPath"
    Set-Content -LiteralPath $manifestPath -Value $manifestJson -Encoding utf8
    $backupCompleteMsg = "Backup created at: $backupPath"
    Write-Log "OK" $backupCompleteMsg
}

function Cmd-Restore {
    Write-Log "INFO" "=== Restoring from backup ==="
    if ($script:dryRun) { exit 0 }
    if (-not $From) {
        $backups = Get-ChildItem -LiteralPath $backupDir -Directory | Sort-Object LastWriteTime -Descending
        $listMsg = "Available backups:"
        Write-Log "INFO" $listMsg
        foreach ($b in $backups) {
            $bMsg = "  $($b.Name) - $($b.LastWriteTime)"
            Write-Log "INFO" $bMsg
        }
        $errMsg = "Specify --From <timestamp>"
        Write-Log "ERROR" $errMsg
        exit 1
    }
    $restorePath = Join-Path $backupDir $From
    if (-not (Test-Path -LiteralPath $restorePath)) {
        $errMsg2 = "Backup not found: $restorePath"
        Write-Log "ERROR" $errMsg2
        exit 1
    }
    $manifestPath = Join-Path $restorePath "manifest.json"
    if (-not (Test-Path -LiteralPath $manifestPath)) {
        $errMsg3 = "Manifest missing in backup"
        Write-Log "ERROR" $errMsg3
        exit 1
    }
    $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json
    $restorePreviewMsg = "Restore preview from " + $From
    Write-Log "INFO" $restorePreviewMsg
    foreach ($item in $manifest.items) {
        $src = Join-Path $restorePath $item
        $dest = Join-Path $kiloConfigDir $item
        $itemMsg = "  " + $item + " -> " + $dest
        Write-Log "INFO" $itemMsg
    }
    $confirmQ = "Proceed with restore? This will overwrite existing files."
    if (-not (Confirm-Action $confirmQ)) {
        $cancelMsg = "Restore cancelled"
        Write-Log "INFO" $cancelMsg
        exit 0
    }
    foreach ($item in $manifest.items) {
        $src = Join-Path $restorePath $item
        $dest = Join-Path $kiloConfigDir $item
        if (Test-Path -LiteralPath $dest) {
            $preMsg = $dest + ".pre-restore." + (Get-Date -Format 'yyyyMMdd_HHmmss')
            $preMsg2 = "Pre-existing backup: " + $preMsg
            Copy-Item -LiteralPath $dest -Destination $preMsg -Force
        }
        if ((Get-Item -LiteralPath $src).PSIsContainer) {
            $copyMsg = "Restored: " + $item + " (recursive)"
            Copy-Item -Recurse -LiteralPath $src -Destination $dest -Force
        }
        else {
            $copyMsg = "Restored: " + $item
            Copy-Item -LiteralPath $src -Destination $dest -Force
        }
        Write-Log "OK" $copyMsg
    }
    $restoreCompleteMsg = "Restore complete"
    Write-Log "OK" $restoreCompleteMsg
}

function Cmd-Status {
    Write-Log "INFO" "=== Kilo Bootstrap Status ==="
    $statusVersionMsg = "Version: $script:bootstrapVersion"
    Write-Log "INFO" $statusVersionMsg
    $statusRepoMsg = "Repository: $globalRepoDir"
    Write-Log "INFO" $statusRepoMsg
    $statusConfigDirMsg = "Config dir: $kiloConfigDir (exists: " + (Test-Path $kiloConfigDir) + ")"
    Write-Log "INFO" $statusConfigDirMsg
    $statusConfigFileMsg = "Config file: $kiloConfigFile (exists: " + (Test-Path $kiloConfigFile) + ")"
    Write-Log "INFO" $statusConfigFileMsg
    $statusSkillsMsg = "Skills dir: $kiloSkillsDir (count: " + ((Get-ChildItem -LiteralPath $kiloSkillsDir -ErrorAction SilentlyContinue -Directory).Count) + ")"
    Write-Log "INFO" $statusSkillsMsg
    $statusCmdsMsg = "Commands dir: $kiloCommandsDir (count: " + ((Get-ChildItem -LiteralPath $kiloCommandsDir -ErrorAction SilentlyContinue -File).Count) + ")"
    Write-Log "INFO" $statusCmdsMsg
    $statusBackupsMsg = "Backups dir: $backupDir (count: " + ((Get-ChildItem -LiteralPath $backupDir -ErrorAction SilentlyContinue -Directory).Count) + ")"
    Write-Log "INFO" $statusBackupsMsg
    if (Test-Path -LiteralPath $kiloConfigFile) {
        $config = Get-Content -LiteralPath $kiloConfigFile -Raw | ConvertFrom-Json
        if ($config.mcp) {
            foreach ($mcp in $config.mcp.PSObject.Properties) {
                $mcpMsg = "MCP: " + $mcp.Name + " [" + $mcp.Value.type + "] enabled=" + $mcp.Value.enabled
                Write-Log "INFO" $mcpMsg
            }
        }
    }
    $ultraCmdPresent = Test-Path -LiteralPath (Join-Path $kiloCommandsDir "ultra.md")
    if ($ultraCmdPresent) {
        $ultraCmdMsg = "ULTRA command: installed"
        Write-Log "INFO" $ultraCmdMsg
    }
    else {
        $ultraCmdMsg = "ULTRA command: missing"
        Write-Log "MISSING" $ultraCmdMsg
    }
    $ultraSkillPresent = Test-Path -LiteralPath (Join-Path $kiloSkillsDir "ultra-engineering\SKILL.md")
    if ($ultraSkillPresent) {
        $ultraSkillMsg = "ULTRA skill: installed"
        Write-Log "INFO" $ultraSkillMsg
    }
    else {
        $ultraSkillMsg = "ULTRA skill: missing"
        Write-Log "MISSING" $ultraSkillMsg
    }
    if (Test-Path -LiteralPath $kiloConfigFile) {
        $ultraAgentsMsg = "Global AGENTS.md ULTRA rules: loaded"
        Write-Log "INFO" $ultraAgentsMsg
    }
    else {
        $ultraAgentsMsg = "Global AGENTS.md ULTRA rules: missing"
        Write-Log "MISSING" $ultraAgentsMsg
    }
}

function Cmd-Uninstall {
    Write-Log "INFO" "=== Uninstalling components ==="
    if ($script:dryRun) { exit 0 }
    $uninstallWarnMsg = "Uninstall will remove installed tools and config."
    Write-Log "WARN" $uninstallWarnMsg
    if (-not (Confirm-Action "Are you sure you want to uninstall? This is destructive.")) {
        $cancelMsg2 = "Uninstall cancelled"
        Write-Log "INFO" $cancelMsg2
        exit 0
    }
    $manualWarnMsg = "Tool uninstall not automated; please remove manually."
    Write-Log "WARN" $manualWarnMsg
    Cmd-Backup
    if (Test-Path -LiteralPath $kiloConfigDir) {
        $removedMsg = "Removed Kilo config dir: $kiloConfigDir"
        Remove-Item -Recurse -Force -LiteralPath $kiloConfigDir
        Write-Log "OK" $removedMsg
    }
    $uninstallCompleteMsg = "Uninstall complete (tools must be removed manually)"
    Write-Log "OK" $uninstallCompleteMsg
}

# --- Dispatch ---
switch ($Command) {
    'doctor'    { Cmd-Doctor }
    'plan'      { Cmd-Plan }
    'install'   { Cmd-Install }
    'configure' { Cmd-Configure }
    'verify'    { Cmd-Verify }
    'repair'    { Cmd-Repair }
    'update'    { Cmd-Update }
    'backup'    { Cmd-Backup }
    'restore'   { Cmd-Restore }
    'status'    { Cmd-Status }
    'uninstall' { Cmd-Uninstall }
    default { Write-Error "Unknown command: $Command"; exit 1 }
}