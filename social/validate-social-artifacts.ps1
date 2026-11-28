#!/usr/bin/env pwsh
# social/validate-social-artifacts.ps1
# Validates the social media ecosystem artifacts: registry JSON, n8n templates, optional MCP
# snippet, skill/command presence, and a high-confidence secret scan. Read-only.
# PowerShell 5.1 compatible. No ternary, no &&/||, full cmdlet names.

$ErrorActionPreference = 'Stop'
$root = (Get-Item -LiteralPath $PSScriptRoot).Parent.FullName
$passed = 0
$failed = 0

function Check([string]$Name, [bool]$Ok, [string]$Detail) {
    if ($Ok) { $script:passed++; Write-Host ("[PASS] " + $Name + " - " + $Detail) }
    else { $script:failed++; Write-Host ("[FAIL] " + $Name + " - " + $Detail) }
}

# --- platforms.json ---
$platformsPath = Join-Path $root "social\registry\platforms.json"
$platOk = $false
$platCount = 0
$reqKeys = @('auth','account_types','publishing','analytics','webhooks','api_approval','token_lifecycle','known_limitations','capability_status','runtime_status')
if (Test-Path -LiteralPath $platformsPath) {
    try {
        $doc = Get-Content -LiteralPath $platformsPath -Raw | ConvertFrom-Json
        $names = @($doc.platforms.PSObject.Properties.Name)
        $platCount = $names.Count
        $missing = 0
        foreach ($n in $names) {
            $p = $doc.platforms.$n
            foreach ($k in $reqKeys) { if (-not $p.PSObject.Properties[$k]) { $missing++; $script:failed++; Write-Host ("[FAIL] platform " + $n + " missing key " + $k) } }
        }
        $platOk = ($platCount -ge 10 -and $missing -eq 0)
    } catch { $platOk = $false; Write-Host ("[FAIL] platforms.json parse: " + $_.Exception.Message) }
}
Check "platforms.json valid" $platOk ("platforms=" + $platCount)

# --- repositories.json ---
$reposPath = Join-Path $root "social\registry\repositories.json"
$reposOk = $false
$repoCount = 0
$allowedVerdicts = @('ADOPT','EMBED','EMBED_OPTIONAL','EXTEND','REFERENCE','REJECT')
if (Test-Path -LiteralPath $reposPath) {
    try {
        $rdoc = Get-Content -LiteralPath $reposPath -Raw | ConvertFrom-Json
        $repoCount = @($rdoc.repositories).Count
        $bad = 0
        foreach ($r in $rdoc.repositories) { if ($allowedVerdicts -notcontains $r.verdict) { $bad++; $script:failed++; Write-Host ("[FAIL] repo " + $r.repo + " bad verdict " + $r.verdict) } }
        $reposOk = ($repoCount -ge 10 -and $bad -eq 0)
    } catch { $reposOk = $false; Write-Host ("[FAIL] repositories.json parse: " + $_.Exception.Message) }
}
Check "repositories.json valid" $reposOk ("repositories=" + $repoCount)

# --- n8n templates ---
$n8nDir = Join-Path $root "templates\n8n"
$n8nFiles = @()
if (Test-Path -LiteralPath $n8nDir) { $n8nFiles = @(Get-ChildItem -LiteralPath $n8nDir -File -Filter *.json -ErrorAction SilentlyContinue) }
$n8nOk = ($n8nFiles.Count -ge 1)
foreach ($f in $n8nFiles) {
    try {
        $t = Get-Content -LiteralPath $f.FullName -Raw | ConvertFrom-Json
        $hasNodes = $t.PSObject.Properties['nodes']
        $hasConns = $t.PSObject.Properties['connections']
        if (-not ($hasNodes -and $hasConns)) { $n8nOk = $false; $script:failed++; Write-Host ("[FAIL] n8n " + $f.Name + " missing nodes/connections") }
    } catch { $n8nOk = $false; $script:failed++; Write-Host ("[FAIL] n8n " + $f.Name + " invalid JSON: " + $_.Exception.Message) }
}
Check "n8n templates valid" $n8nOk ("templates=" + $n8nFiles.Count)

# --- optional MCP snippet ---
$mcpPath = Join-Path $root "config-templates\mcp-social.optional.jsonc"
$mcpOk = $false
if (Test-Path -LiteralPath $mcpPath) {
    try { $m = Get-Content -LiteralPath $mcpPath -Raw | ConvertFrom-Json; $mcpOk = ($m.mcp.PSObject.Properties['social'] -ne $null) } catch { $mcpOk = $false }
}
Check "optional MCP snippet valid" $mcpOk "config-templates/mcp-social.optional.jsonc"

# --- skill + commands present ---
$skillPath = Join-Path $root "infrastructure\skills\social-media-ecosystem\SKILL.md"
Check "skill present" (Test-Path -LiteralPath $skillPath) "social-media-ecosystem/SKILL.md"
$cmds = @("social-accounts.md","social-publish.md","social-inbox.md","social-analytics.md")
$cmdMissing = 0
foreach ($c in $cmds) { if (-not (Test-Path -LiteralPath (Join-Path $root ("infrastructure\commands\" + $c)))) { $cmdMissing++ } }
Check "commands present" ($cmdMissing -eq 0) ("missing=" + $cmdMissing)

# --- docs present ---
$docs = @("SOCIAL_MEDIA_ECOSYSTEM.md","SOCIAL_MEDIA_REPOSITORY_CATALOG.md","SOCIAL_MEDIA_PLATFORM_MATRIX.md","SOCIAL_MEDIA_ARCHITECTURE.md","SOCIAL_MEDIA_SECURITY.md","SOCIAL_MEDIA_DEPLOYMENT.md","SOCIAL_MEDIA_AUTOMATION_RECIPES.md","SOCIAL_MEDIA_AGENT_GUIDE.md")
$docMissing = 0
foreach ($d in $docs) { if (-not (Test-Path -LiteralPath (Join-Path $root ("docs\" + $d)))) { $docMissing++; Write-Host ("[FAIL] missing doc " + $d) } }
Check "docs present" ($docMissing -eq 0) ("missing=" + $docMissing)

# --- high-confidence secret scan ---
$scanRoots = @((Join-Path $root "social"), (Join-Path $root "templates\n8n"))
$pat = 'sk-[A-Za-z0-9]{20,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]{10,}'
$secretHits = 0
foreach ($sr in $scanRoots) {
    if (Test-Path -LiteralPath $sr) {
        $hits = Get-ChildItem -LiteralPath $sr -Recurse -File -ErrorAction SilentlyContinue | Select-String -Pattern $pat -CaseSensitive:$false
        if ($hits) { $secretHits = $secretHits + @($hits).Count; $hits | Select-Object Path,LineNumber | ForEach-Object { Write-Host ("[FAIL] possible secret in " + $_.Path + ":" + $_.LineNumber) } }
    }
}
# also scan the social docs
$docHits = Get-ChildItem -LiteralPath (Join-Path $root "docs") -File -Filter "SOCIAL_MEDIA_*.md" -ErrorAction SilentlyContinue | Select-String -Pattern $pat -CaseSensitive:$false
if ($docHits) { $secretHits = $secretHits + @($docHits).Count }
Check "no secrets in artifacts" ($secretHits -eq 0) ("hits=" + $secretHits)

# --- summary ---
Write-Host ""
Write-Host ("SUMMARY: " + $passed + " passed, " + $failed + " failed")
Write-Host "Runtime note: all live social tests remain BLOCKED (no credentials/approvals)."
if ($failed -gt 0) { exit 1 }
exit 0
