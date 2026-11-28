#!/usr/bin/env pwsh
# bootstrap/platforms/windows/windows.ps1
# Platform adapter for Windows-specific bootstrap operations.
# PowerShell 5.1 compatible.

param([string]$Action, $Params = @{})

function Invoke-PlatformAdapter {
    param([string]$Action, $Params = @{})
    begin {
        $script:winToolDir = (Join-Path $env:LOCALAPPDATA "kilo-tools")
        $script:configDir = (Join-Path $env:USERPROFILE ".config\kilo")
        $script:scriptsDir = (Join-Path $script:configDir "command")
        $script:skillsDir = (Join-Path $script:configDir "skills")
    }
    process {
        switch ($Action) {
            "detect-ssh" {
                # Check for OpenSSH on Windows
                if (Get-Command ssh -ErrorAction SilentlyContinue) {
                    Write-Log "OK" "OpenSSH client detected on Windows"
                } else {
                    Write-Log "WARN" "OpenSSH client not found; enable via Settings > Apps > Optional Features"
                }
            }
            "detect-sftp" {
                # SFTP on Windows uses underlying OpenSSH
                Invoke-PlatformAdapter -Action "detect-ssh"
            }
            "resolve-path" {
                # Resolve {KILO_CONFIG_DIR} placeholder in paths
                if ($Params.Path -match '\\{\{KILO_CONFIG_DIR\}\\}') {
                    $resolved = $Params.Path -replace '\\{\{KILO_CONFIG_DIR\}\\}',
                        (Join-Path $env:USERPROFILE ".config\kilo")
                    Write-Log "OK" "Resolved: $resolved"
                }
            }
            "list-skills" {
                # List registered skills from config dir
                if (Test-Path -LiteralPath $script:skillsDir) {
                    Get-ChildItem -LiteralPath $script:skillsDir | ForEach-Object {
                        Write-Log "INFO" "Skill: $($_.Name)"
                    }
                } else {
                    Write-Log "WARN" "Skills dir not found: $script:skillsDir"
                }
            }
            "list-commands" {
                # List registered commands
                if (Test-Path -LiteralPath $script:scriptsDir) {
                    Get-ChildItem -LiteralPath $script:scriptsDir | ForEach-Object {
                        Write-Log "INFO" "Command: $($_.Name)"
                    }
                } else {
                    Write-Log "WARN" "Commands dir not found: $script:scriptsDir"
                }
            }
            default {
                Write-Log "WARN" "Unknown platform adapter action: $Action"
            }
        }
    }
}

# Run if executed directly (not sourced)
if ($MyInvocation.MyCommand.Name -ne 'Invoke-PlatformAdapter') {
    Invoke-PlatformAdapter -Action $Action -Params $Params
}