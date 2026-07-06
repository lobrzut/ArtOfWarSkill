# ArtOfWarSkill â€” cross-tool installer (Windows)
# Usage: .\install.ps1 [-Target cursor|claude|antigravity|all]

param(
    [ValidateSet("cursor", "claude", "antigravity", "all")]
    [string]$Target = "all",
    [string]$Repo = "https://github.com/lobrzut/ArtOfWarSkill.git"
)

$SkillName = "art-of-war-skill"
$ErrorActionPreference = "Stop"

function Install-Skill($BasePath) {
    $dest = Join-Path $BasePath $SkillName
    if (Test-Path $dest) {
        Write-Host "Updating existing install at $dest"
        Push-Location $dest
        git pull --ff-only 2>$null
        if ($LASTEXITCODE -ne 0) {
            Pop-Location
            Remove-Item -Recurse -Force $dest
            git clone $Repo $dest
        } else {
            Pop-Location
        }
    } else {
        New-Item -ItemType Directory -Force -Path $BasePath | Out-Null
        git clone $Repo $dest
    }
    Write-Host "Installed to $dest"
}

$userHome = $env:USERPROFILE

$TargetPaths = @{
    cursor      = @(
        (Join-Path $userHome ".cursor\skills")
    )
    claude      = @(
        (Join-Path $userHome ".claude\skills")
    )
    antigravity = @(
        (Join-Path $userHome ".gemini\config\skills"),   # official global (Antigravity docs)
        (Join-Path $userHome ".agents\skills"),          # universal / OpenCode / many tools
        (Join-Path $userHome ".gemini\antigravity\skills") # legacy community path
    )
}

function Get-InstallPaths([string]$Choice) {
    switch ($Choice) {
        "cursor"      { return $TargetPaths.cursor }
        "claude"      { return $TargetPaths.claude }
        "antigravity" { return $TargetPaths.antigravity }
        "all" {
            $all = @()
            foreach ($key in @("cursor", "claude", "antigravity")) {
                $all += $TargetPaths[$key]
            }
            return ($all | Select-Object -Unique)
        }
    }
}

foreach ($base in (Get-InstallPaths $Target)) {
    Install-Skill $base
}

Write-Host ""
Write-Host "Art of War Skill installed ($Target). Restart your agent host."
Write-Host "Try: 'Mam negocjacje z dostawca. Jak podejsc strategicznie?'"
Write-Host ""
Write-Host "Brain MCP: get_skill('art-of-war-skill') after claude target install."

