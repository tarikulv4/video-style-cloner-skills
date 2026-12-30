# ==============================================================================
# video-style-cloner — One-Command Installer for Claude Code (Windows)
# Repo: https://github.com/tarikulv4/video-style-cloner-skills
# Usage: irm https://raw.githubusercontent.com/tarikulv4/video-style-cloner-skills/main/install.ps1 | iex
# ==============================================================================

$ErrorActionPreference = "Stop"

$RepoOwner = "tarikulv4"
$RepoName  = "video-style-cloner-skills"
$Branch    = "main"
$SkillName = "video-style-cloner"

$SkillsRoot = Join-Path $env:USERPROFILE ".claude\skills"
$TargetDir  = Join-Path $SkillsRoot $SkillName
$TempDir    = Join-Path ([System.IO.Path]::GetTempPath()) ("vsc_install_" + [Guid]::NewGuid().ToString("N"))
$ZipPath    = Join-Path $TempDir "repo.zip"

try {
    Write-Host ""
    Write-Host "==========================================================" -ForegroundColor Cyan
    Write-Host "  Installing Claude Skill: $SkillName" -ForegroundColor Cyan
    Write-Host "  Target: $TargetDir" -ForegroundColor Cyan
    Write-Host "==========================================================" -ForegroundColor Cyan
    Write-Host ""

    New-Item -ItemType Directory -Force -Path $TempDir | Out-Null
    New-Item -ItemType Directory -Force -Path $SkillsRoot | Out-Null

    $ArchiveUrl = "https://github.com/$RepoOwner/$RepoName/archive/refs/heads/$Branch.zip"
    Write-Host "[1/3] Downloading from GitHub..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $ArchiveUrl -OutFile $ZipPath -UseBasicParsing

    Write-Host "[2/3] Extracting $SkillName..." -ForegroundColor Yellow
    Expand-Archive -Path $ZipPath -DestinationPath $TempDir -Force

    $SrcDir = Join-Path $TempDir "$RepoName-$Branch\skill\$SkillName"
    if (-not (Test-Path (Join-Path $SrcDir "SKILL.md"))) {
        throw "SKILL.md not found in downloaded archive at $SrcDir"
    }

    if (Test-Path $TargetDir) {
        Write-Host "  Updating existing installation at $TargetDir..." -ForegroundColor Gray
        Remove-Item -Recurse -Force $TargetDir
    }

    Write-Host "[3/3] Installing into $TargetDir..." -ForegroundColor Yellow
    Copy-Item -Recurse -Force $SrcDir $TargetDir

    Write-Host ""
    Write-Host "SUCCESS! '$SkillName' has been installed." -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor White
    Write-Host "  1. Open Claude Code in your project folder."
    Write-Host "  2. Verify by asking:  What skills do you have?"
    Write-Host "  3. Start editing:     Edit my reel with video-style-cloner."
    Write-Host "                        Raw footage is in raw/, style reference is in reference/, B-roll is in broll/."
    Write-Host ""
}
finally {
    if (Test-Path $TempDir) {
        Remove-Item -Recurse -Force $TempDir -ErrorAction SilentlyContinue
    }
}
