<#
.SYNOPSIS
  Copies skills from skills/ into the target skills directory (default: ~/.claude/skills).
  Safe to re-run.

.EXAMPLE
  .\scripts\install.ps1
  .\scripts\install.ps1 flashcards quiz
  .\scripts\install.ps1 -SkillsDir .agent\skills
  $env:SKILLS_DIR = "$HOME\.agents\skills"; .\scripts\install.ps1
#>

[CmdletBinding()]
param(
  [string]$SkillsDir,
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$Skills
)

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$SkillsRoot = Join-Path $RepoRoot "skills"

if (-not (Test-Path -LiteralPath $SkillsRoot -PathType Container)) {
  Write-Error "Skills directory not found at $SkillsRoot"
  exit 1
}

if ($SkillsDir) {
  $Dest = $SkillsDir
} elseif ($env:SKILLS_DIR) {
  $Dest = $env:SKILLS_DIR
} elseif ($env:CLAUDE_SKILLS_DIR) {
  $Dest = $env:CLAUDE_SKILLS_DIR
} else {
  $Dest = Join-Path $HOME ".claude\skills"
}

if (-not $Skills -or $Skills.Count -eq 0) {
  $Skills = Get-ChildItem -LiteralPath $SkillsRoot -Directory | Select-Object -ExpandProperty Name
}

if (-not $Skills -or $Skills.Count -eq 0) {
  Write-Host "No skills found in $SkillsRoot yet."
  exit 0
}

if (-not (Test-Path -LiteralPath $Dest)) {
  New-Item -ItemType Directory -Path $Dest -Force | Out-Null
}

foreach ($s in $Skills) {
  $Src = Join-Path $SkillsRoot $s
  if (-not (Test-Path -LiteralPath $Src -PathType Container)) {
    Write-Error "No skill named '$s' found in $SkillsRoot"
    exit 1
  }

  $Target = Join-Path $Dest $s
  if (Test-Path -LiteralPath $Target) {
    Remove-Item -LiteralPath $Target -Recurse -Force
  }

  Copy-Item -LiteralPath $Src -Destination $Target -Recurse -Force
  Write-Host "Installed $s -> $Target"
}

Write-Host "Done! Skills installed in $Dest"
