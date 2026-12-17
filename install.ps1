<#
.SYNOPSIS
  Universal 1-Command Windows Installer for UI_UX_Skill Suite
.EXAMPLE
  .\install.ps1
  .\install.ps1 -Target antigravity -WithCli
  .\install.ps1 -Target all -WithCli
#>
param(
  [ValidateSet('auto','all','antigravity','claude','cursor','codex','gemini','windsurf')]
  [string]$Target = 'auto',
  [switch]$WithCli
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$HomeDir = $env:USERPROFILE
$MarkerStart = '<!-- UI_UX_SKILL_PIPELINE_START -->'
$MarkerEnd   = '<!-- UI_UX_SKILL_PIPELINE_END -->'
$PipelineText = Get-Content -Raw -Encoding UTF8 (Join-Path $RepoRoot 'rules\HUMANIZED_UI_PIPELINE.md')

function Append-PipelineBlock([string]$DestFile) {
  $dir = Split-Path -Parent $DestFile
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }
  if (-not (Test-Path $DestFile)) { New-Item -ItemType File -Force -Path $DestFile | Out-Null }
  $existing = Get-Content -Raw -Encoding UTF8 $DestFile
  if ($existing -and $existing.Contains($MarkerStart)) {
    Write-Host "  [skip] Pipeline block already present in $DestFile"
    return
  }
  $block = "`n$MarkerStart`n$PipelineText`n$MarkerEnd`n"
  Add-Content -Path $DestFile -Value $block -Encoding UTF8
  Write-Host "  [ok] Appended Auto-Routing UI/UX Pipeline -> $DestFile"
}

function Copy-AllSkills([string]$SkillsDest) {
  if (-not (Test-Path $SkillsDest)) { New-Item -ItemType Directory -Force -Path $SkillsDest | Out-Null }
  Get-ChildItem -Directory (Join-Path $RepoRoot 'plugins') | ForEach-Object {
    $skillsSrc = Join-Path $_.FullName 'skills'
    if (-not (Test-Path $skillsSrc)) { return }
    if (Test-Path (Join-Path $skillsSrc 'SKILL.md')) {
      $sname = $_.Name -replace '-plugin$',''
      $dest = Join-Path $SkillsDest $sname
      if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
      Copy-Item -Recurse -Force $skillsSrc $dest
    } else {
      Get-ChildItem -Directory $skillsSrc | ForEach-Object {
        $dest = Join-Path $SkillsDest $_.Name
        if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
        Copy-Item -Recurse -Force $_.FullName $dest
      }
    }
  }
  Write-Host "  [ok] Installed all 6 skill bundles -> $SkillsDest"
}

function Install-Antigravity {
  $destRoot = Join-Path $HomeDir '.gemini\config\plugins'
  Write-Host "[Antigravity] Installing global plugins -> $destRoot"
  if (-not (Test-Path $destRoot)) { New-Item -ItemType Directory -Force -Path $destRoot | Out-Null }
  Get-ChildItem -Directory (Join-Path $RepoRoot 'plugins') | ForEach-Object {
    $dest = Join-Path $destRoot $_.Name
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse -Force $_.FullName $dest
  }
  Write-Host "  [ok] Installed 6 global Antigravity plugins (astryx, hallmark, unslop, hairline, ui-ux-pro-max-plugin, graphify-plugin)"
}

function Install-Claude {
  Write-Host "[Claude Code] Installing global skills & CLAUDE.md pipeline..."
  Copy-AllSkills (Join-Path $HomeDir '.claude\skills')
  Append-PipelineBlock (Join-Path $HomeDir '.claude\CLAUDE.md')
}

function Install-Cursor {
  Write-Host "[Cursor] Installing global skills & rules..."
  Copy-AllSkills (Join-Path $HomeDir '.cursor\skills')
  $rulesDir = Join-Path $HomeDir '.cursor\rules'
  if (-not (Test-Path $rulesDir)) { New-Item -ItemType Directory -Force -Path $rulesDir | Out-Null }
  Copy-Item -Force (Join-Path $RepoRoot 'rules\HUMANIZED_UI_PIPELINE.md') (Join-Path $rulesDir 'humanized-ui-pipeline.mdc')
  Write-Host "  [ok] Installed Cursor global rule -> $rulesDir\humanized-ui-pipeline.mdc"
}

function Install-Codex {
  Write-Host "[Codex / OpenAI Agents] Installing global skills & AGENTS.md..."
  Copy-AllSkills (Join-Path $HomeDir '.codex\skills')
  Append-PipelineBlock (Join-Path $HomeDir '.codex\AGENTS.md')
}

function Install-GeminiCli {
  Write-Host "[Gemini CLI] Installing global skills & GEMINI.md..."
  Copy-AllSkills (Join-Path $HomeDir '.gemini\skills')
  Append-PipelineBlock (Join-Path $HomeDir '.gemini\GEMINI.md')
}

function Install-Windsurf {
  Write-Host "[Windsurf] Installing global pipeline rule..."
  Append-PipelineBlock (Join-Path $HomeDir '.codeium\windsurf\memories\global_rules.md')
}

switch ($Target) {
  'antigravity' { Install-Antigravity }
  'claude'      { Install-Claude }
  'cursor'      { Install-Cursor }
  'codex'       { Install-Codex }
  'gemini'      { Install-GeminiCli }
  'windsurf'    { Install-Windsurf }
  'all' {
    Install-Antigravity; Install-Claude; Install-Cursor; Install-Codex; Install-GeminiCli; Install-Windsurf
  }
  'auto' {
    $any = $false
    if ((Test-Path (Join-Path $HomeDir '.gemini\config')) -or (Test-Path (Join-Path $HomeDir '.gemini\antigravity'))) { Install-Antigravity; $any = $true }
    if (Test-Path (Join-Path $HomeDir '.claude')) { Install-Claude; $any = $true }
    if (Test-Path (Join-Path $HomeDir '.cursor')) { Install-Cursor; $any = $true }
    if (Test-Path (Join-Path $HomeDir '.codex')) { Install-Codex; $any = $true }
    if (Test-Path (Join-Path $HomeDir '.codeium\windsurf')) { Install-Windsurf; $any = $true }
    if (-not $any) { Install-Antigravity; Install-Claude; Install-Cursor }
  }
}

if ($WithCli) {
  if (Get-Command npm -ErrorAction SilentlyContinue) {
    Write-Host "[CLI] Installing @astryxdesign/cli globally..."
    npm install -g @astryxdesign/cli
  } else {
    Write-Host "[CLI] npm not found — skipping @astryxdesign/cli."
  }
}

Write-Host "`nDone! All 6 UI/UX plugins & the Humanized Auto-Routing Pipeline are active across all projects."
