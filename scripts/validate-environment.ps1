#!/usr/bin/env pwsh
# Kilo validate-environment script
# Usage: & validate-environment.ps1
# Runs the 3-scenario cross-project validation in an isolated temp workspace.
param([string]$TempRoot = "$env:TEMP\kilo-validation")

$ErrorActionPreference = 'Stop'
# Resolve repository root dynamically from this script's location (never hardcode the user path)
$repoRoot = (Get-Item -LiteralPath $PSScriptRoot).Parent.FullName
$ts = Get-Date -Format "yyyyMMdd_HHmmss"
$validationRoot = Join-Path $TempRoot ("run-" + $ts)
New-Item -ItemType Directory -Force -Path $validationRoot | Out-Null

Write-Host "Isolated validation workspace: $validationRoot"

# Scenario A â€” simple web app
$scenarioA = Join-Path $validationRoot "scenario-a-simple-web-app"
New-Item -ItemType Directory -Force -Path $scenarioA | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot "templates\web-app\template-index.html") -Destination (Join-Path $scenarioA "index.html") -Force
Write-Host "[scenario A] simple web app scaffolded"

# Scenario B â€” api backend
$scenarioB = Join-Path $validationRoot "scenario-b-api-backend"
New-Item -ItemType Directory -Force -Path $scenarioB | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot "templates\api-backend\template-service.ts") -Destination (Join-Path $scenarioB "account.service.ts") -Force
Write-Host "[scenario B] API backend scaffolded"

# Scenario C â€” ecommerce product page
$scenarioC = Join-Path $validationRoot "scenario-c-ecommerce"
New-Item -ItemType Directory -Force -Path $scenarioC | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot "templates\ecommerce\template-product-page.html") -Destination (Join-Path $scenarioC "product.html") -Force
Write-Host "[scenario C] e-commerce product page scaffolded"

function Check-NoOverflowMask([string]$htmlPath) {
    $content = Get-Content -LiteralPath $htmlPath -Raw
    if ($content -match 'overflow-x:\s*(hidden|clip)') { return $false }
    return $true
}
function Check-LabelBindings([string]$htmlPath) {
    $content = Get-Content -LiteralPath $htmlPath -Raw
    $labels = [regex]::Matches($content, 'htmlFor="([^"]+)"')
    $found = $true
    foreach ($m in $labels) {
        $id = $m.Groups[1].Value
        if ($content -notmatch ('id="' + [regex]::Escape($id) + '"')) { $found = $false; break }
    }
    return $found
}
function Check-NoProhibited3D([string]$htmlPath) {
    $content = Get-Content -LiteralPath $htmlPath -Raw
    $prohibited = @("duck.glb", "boxanimated.glb", "cesiummilktruck.glb")
    foreach ($p in $prohibited) { if ($content -match [regex]::Escape($p)) { return $false } }
    return $true
}

$report = New-Object PSObject
$report | Add-Member -MemberType NoteProperty -Name "runId" -Value ("run-" + $ts)
$report | Add-Member -MemberType NoteProperty -Name "workspace" -Value $validationRoot
$report | Add-Member -MemberType NoteProperty -Name "timestamp" -Value (Get-Date -Format "o")
$scenarios = New-Object System.Collections.Generic.List[PSObject]

# Scenario A results
$a = [pscustomobject]@{
    scenario = "simple-web-app"
    checks = [pscustomobject]@{
        htmlStructure = (Test-Path -LiteralPath (Join-Path $scenarioA "index.html"))
        noOverflowMasking = Check-NoOverflowMask (Join-Path $scenarioA "index.html")
        labelBindings = Check-LabelBindings (Join-Path $scenarioA "index.html")
        noProhibited3D = Check-NoProhibited3D (Join-Path $scenarioA "index.html")
    }
}
$scenarios.Add($a)

# Scenario B results (TypeScript static if tsc available)
$bChecks = [pscustomobject]@{ tsTemplateExists = (Test-Path -LiteralPath (Join-Path $scenarioB "account.service.ts")) }
if (Get-Command tsc -ErrorAction SilentlyContinue) {
    $tscOut = & tsc --noEmit (Join-Path $scenarioB "account.service.ts") 2>&1 | Out-String
    $bChecks | Add-Member -MemberType NoteProperty -Name "tscNoEmitPassed" -Value ($LASTEXITCODE -eq 0)
    $bChecks | Add-Member -MemberType NoteProperty -Name "tscOutput" -Value $tscOut
}
$b = [pscustomobject]@{ scenario = "api-backend"; checks = $bChecks }
$scenarios.Add($b)

# Scenario C results
$cContent = Get-Content -LiteralPath (Join-Path $scenarioC "product.html") -Raw
$c = [pscustomobject]@{
    scenario = "ecommerce-product-page"
    checks = [pscustomobject]@{
        htmlStructure = (Test-Path -LiteralPath (Join-Path $scenarioC "product.html"))
        noOverflowMasking = Check-NoOverflowMask (Join-Path $scenarioC "product.html")
        labelBindings = Check-LabelBindings (Join-Path $scenarioC "product.html")
        noProhibited3D = Check-NoProhibited3D (Join-Path $scenarioC "product.html")
        variantSelectorPresent = $cContent -match 'variant-selector'
        skuDisplayPresent = $cContent -match 'sku'
        addToCartPresent = $cContent -match 'add-to-cart'
    }
}
$scenarios.Add($c)

$report | Add-Member -MemberType NoteProperty -Name "scenarios" -Value $scenarios
$report | ConvertTo-Json -Depth 5 | Out-File -FilePath (Join-Path $validationRoot "validation-report.json") -Encoding utf8

Write-Host ("`nValidation report written to " + (Join-Path $validationRoot "validation-report.json"))
Write-Host "Scenarios: $($scenarios.Count)"

$allPass = $true
foreach ($s in $scenarios) {
    foreach ($check in $s.checks.PSObject.Properties) {
        $v = $check.Value
        if ($v -is [bool] -and $v -eq $false) { $allPass = $false }
    }
}
if (-not $allPass) { exit 1 } else { exit 0 }
