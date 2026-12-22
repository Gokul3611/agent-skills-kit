<#
.SYNOPSIS
  Install core AI coding skills and global workflow rules for Claude Code, Codex, and Antigravity (AGY).
.EXAMPLE
  irm https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main/install.ps1 | iex
.EXAMPLE
  .\install.ps1 -Target agy -Update
#>
param(
  [ValidateSet('all', 'claude', 'codex', 'agy')]
  [string]$Target = 'all',
  [switch]$SkipRules,
  [switch]$Update
)

$ErrorActionPreference = 'Stop'

$RepoRaw = 'https://raw.githubusercontent.com/Gokul3611/agent-skills-kit/main'
$KitDir = Join-Path $HOME '.agent-skills-kit'
$ReposDir = Join-Path $KitDir 'repos'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw 'git is required. Install Git for Windows and retry.'
}

$Skills = @(
  @{ Name = 'superpowers';            Url = 'https://github.com/obra/superpowers.git' }
  @{ Name = 'mattpocock-skills';      Url = 'https://github.com/mattpocock/skills.git' }
  @{ Name = 'addyosmani-agent-skills';Url = 'https://github.com/addyosmani/agent-skills.git' }
  @{ Name = 'andrej-karpathy-skills'; Url = 'https://github.com/multica-ai/andrej-karpathy-skills.git' }
  @{ Name = 'ponytail';               Url = 'https://github.com/DietrichGebert/ponytail.git' }
  @{ Name = 'caveman';                Url = 'https://github.com/JuliusBrussee/caveman.git' }
  @{ Name = 'everything-claude-code'; Url = 'https://github.com/affaan-m/ECC.git' }
  @{ Name = 'anthropic-skills';       Url = 'https://github.com/anthropics/skills.git' }
  @{ Name = 'ui-ux-pro-max';          Url = 'https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git' }
  @{ Name = 'impeccable';             Url = 'https://github.com/pbakaus/impeccable.git' }
  @{ Name = 'graphify';               Url = 'https://github.com/Graphify-Labs/graphify.git' }
  @{ Name = 'understand-anything';    Url = 'https://github.com/KnowifyLab/Understand-Anything.git' }
)

New-Item -ItemType Directory -Force -Path $ReposDir | Out-Null

Write-Host "==> Downloading/updating $($Skills.Count) skill repositories into $ReposDir"
foreach ($s in $Skills) {
  $dest = Join-Path $ReposDir $s.Name
  if (Test-Path (Join-Path $dest '.git')) {
    if ($Update) {
      Write-Host "  [update] $($s.Name)"
      git -C $dest pull --ff-only --quiet
      if ($LASTEXITCODE -ne 0) {
        Write-Warning "  failed to update $($s.Name), keeping existing copy"
      }
    } else {
      Write-Host "  [skip]   $($s.Name) (already cloned; pass -Update to pull)"
    }
  } else {
    Write-Host "  [clone]  $($s.Name)"
    git clone --depth 1 --quiet $s.Url $dest
    if ($LASTEXITCODE -ne 0) {
      Write-Warning "  failed to clone $($s.Name)"
    }
  }
}

function Copy-Skills {
  param(
    [string]$Label,
    [string]$SkillsDir
  )
  Write-Host "==> Installing skills for $Label -> $SkillsDir"
  New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null
  foreach ($s in $Skills) {
    $src = Join-Path $ReposDir $s.Name
    $dst = Join-Path $SkillsDir $s.Name
    if (-not (Test-Path $src)) { continue }
    if (Test-Path $dst) {
      if ($Update) {
        $item = Get-Item $dst -Force
        if ($item.LinkType) {
          Remove-Item $dst -Force
        } else {
          Remove-Item $dst -Recurse -Force
        }
      } else {
        Write-Host "  [skip]   $dst exists (pass -Update to refresh)"
        continue
      }
    }
    try {
      New-Item -ItemType Junction -Path $dst -Target $src | Out-Null
    } catch {
      Copy-Item -Path $src -Destination $dst -Recurse -Force
    }
  }
}

function Set-RulesBlock {
  param(
    [string]$Label,
    [string]$RulesFile,
    [string]$RulesContent
  )
  $startMarker = '<!-- BEGIN agent-skills-kit -->'
  $endMarker   = '<!-- END agent-skills-kit -->'

  $parent = Split-Path -Parent $RulesFile
  New-Item -ItemType Directory -Force -Path $parent | Out-Null

  $existing = ''
  if (Test-Path $RulesFile) {
    Copy-Item -Path $RulesFile -Destination "$RulesFile.bak" -Force
    $existing = Get-Content -Path $RulesFile -Raw
    if ($null -eq $existing) { $existing = '' }
  }

  $pattern = "(?s)\r?\n?$([regex]::Escape($startMarker)).*?$([regex]::Escape($endMarker))\r?\n?"
  $cleaned = [regex]::Replace($existing, $pattern, '').TrimEnd()
  $block = "$startMarker`n$($RulesContent.Trim())`n$endMarker`n"
  $final = if ($cleaned) { "$cleaned`n`n$block" } else { $block }

  Set-Content -Path $RulesFile -Value $final -Encoding UTF8
  Write-Host "==> Updated rules for $Label -> $RulesFile (backup: $RulesFile.bak)"
}

$RulesContent = ''
if (-not $SkipRules) {
  $localRules = if ($PSScriptRoot) { Join-Path $PSScriptRoot 'rules\CORE_RULES.md' } else { $null }
  if ($localRules -and (Test-Path $localRules)) {
    $RulesContent = Get-Content -Path $localRules -Raw
  } else {
    $RulesContent = (Invoke-WebRequest -Uri "$RepoRaw/rules/CORE_RULES.md" -UseBasicParsing).Content
  }
}

if ($Target -in @('all', 'claude')) {
  Copy-Skills -Label 'Claude Code' -SkillsDir (Join-Path $HOME '.claude\skills')
  if (-not $SkipRules) {
    Set-RulesBlock -Label 'Claude Code' -RulesFile (Join-Path $HOME '.claude\CLAUDE.md') -RulesContent $RulesContent
  }
}

if ($Target -in @('all', 'codex')) {
  Copy-Skills -Label 'Codex' -SkillsDir (Join-Path $HOME '.codex\skills')
  if (-not $SkipRules) {
    Set-RulesBlock -Label 'Codex' -RulesFile (Join-Path $HOME '.codex\AGENTS.md') -RulesContent $RulesContent
  }
}

if ($Target -in @('all', 'agy')) {
  Copy-Skills -Label 'Antigravity (AGY)' -SkillsDir (Join-Path $HOME '.gemini\config\skills')
  if (-not $SkipRules) {
    Set-RulesBlock -Label 'Antigravity (AGY)' -RulesFile (Join-Path $HOME '.gemini\GEMINI.md') -RulesContent $RulesContent
  }
}

Write-Host '==> Done. Restart Claude / Codex / Antigravity to load the new skills and rules.'
