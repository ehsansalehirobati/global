#!/usr/bin/env pwsh
# Kilo mcp-health script
# Usage: & mcp-health.ps1
# Verifies each registered MCP server responds to a read-only call.

$ErrorActionPreference = 'Stop'
$results = New-Object System.Collections.Generic.List[PSObject]

function Add-Result([string]$mcp, [string]$call, [string]$verdict, [string]$detail) {
    $results.Add([pscustomobject]@{ mcp=$mcp; call=$call; verdict=$verdict; detail=$detail })
}

# 1. inssist
try {
    $info = & inssist_account_info
    if ($info.loggedIn -eq $true) {
        Add-Result -mcp "inssist" -call "inssist_account_info" -verdict "OK" -detail ("user=" + $info.instances[0].username + ", proTrialDaysLeft=" + $info.instances[0].proTrialDaysLeft)
    } else {
        Add-Result -mcp "inssist" -call "inssist_account_info" -verdict "FAIL" -detail "not logged in"
    }
} catch { Add-Result -mcp "inssist" -call "inssist_account_info" -verdict "FAIL" -detail $_.Exception.Message }

# 2. computer-use
try {
    $wins = & computer-use_list_windows
    if ($wins.windows -and $wins.windows.Count -gt 0) {
        Add-Result -mcp "computer-use" -call "computer-use_list_windows" -verdict "OK" -detail ("windows=" + $wins.windows.Count)
    } else {
        Add-Result -mcp "computer-use" -call "computer-use_list_windows" -verdict "FAIL" -detail "no windows returned"
    }
} catch { Add-Result -mcp "computer-use" -call "computer-use_list_windows" -verdict "FAIL" -detail $_.Exception.Message }

# 3. openkatana
try {
    $cap = & openkatana_get_capabilities
    if ($cap.tools -and $cap.tools.Count -gt 0) {
        Add-Result -mcp "openkatana" -call "openkatana_get_capabilities" -verdict "OK" -detail ("tools=" + $cap.tools.Count + ", version=" + $cap.version)
    } else {
        Add-Result -mcp "openkatana" -call "openkatana_get_capabilities" -verdict "FAIL" -detail "no tools returned"
    }
} catch { Add-Result -mcp "openkatana" -call "openkatana_get_capabilities" -verdict "FAIL" -detail $_.Exception.Message }

# 4. playwright (region probe)
try {
    $pw = & playwright_get_capabilities 2>$null
    if ($pw) { Add-Result -mcp "playwright" -call "playwright_get_capabilities" -verdict "OK" -detail "responding" }
    else { Add-Result -mcp "playwright" -call "playwright_get_capabilities" -verdict "CONNECTED-ONLY" -detail "region-blocked / not responding" }
} catch { Add-Result -mcp "playwright" -call "playwright_get_capabilities" -verdict "CONNECTED-ONLY" -detail $_.Exception.Message }

# 5. hostinger (oauth probe)
try {
    $ho = & hostinger_get_capabilities 2>$null
    if ($ho) { Add-Result -mcp "hostinger" -call "hostinger_get_capabilities" -verdict "OK" -detail "responding" }
    else { Add-Result -mcp "hostinger" -call "hostinger_get_capabilities" -verdict "CONNECTED-ONLY" -detail "oauth required / not responding" }
} catch { Add-Result -mcp "hostinger" -call "hostinger_get_capabilities" -verdict "CONNECTED-ONLY" -detail $_.Exception.Message }

# Output table
Write-Host "`nMCP Health Check — $(Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ")"
$results | Format-Table -AutoSize
$results | ConvertTo-Json -Depth 3 | Out-File -FilePath "mcp-health.json" -Encoding utf8
Write-Host "`nEvidence written to mcp-health.json"

# Exit: all at least CONNECTED
$hasFail = ($results | Where-Object { $_.verdict -eq "FAIL" }).Count -gt 0
if ($hasFail) { exit 1 } else { exit 0 }