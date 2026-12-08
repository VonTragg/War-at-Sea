# Copies this repo into the March of the Eagles mod folder so the launcher can load it.
# Usage:  .\deploy.ps1            (default Steam install)
#         .\deploy.ps1 -GameDir "D:\SteamLibrary\steamapps\common\March of the Eagles"
param(
    [string]$GameDir = "C:\Program Files (x86)\Steam\steamapps\common\March of the Eagles"
)

$ErrorActionPreference = "Stop"
$repo   = $PSScriptRoot
$modDir = Join-Path $GameDir "mod"
$target = Join-Path $modDir "War at Sea"

if (-not (Test-Path $modDir)) { throw "Mod folder not found: $modDir" }

# Mirror the mod content folders (removes files deleted in the repo).
robocopy $repo $target /MIR /NFL /NDL /NJH /NP `
    /XD .git .claude `
    /XF "War at Sea.mod" deploy.ps1 README.md .gitignore .gitattributes | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed with exit code $LASTEXITCODE" }

Copy-Item (Join-Path $repo "War at Sea.mod") $modDir -Force
Write-Host "Deployed War at Sea to $target"
