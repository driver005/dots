#Requires -Version 5.1
<#
.SYNOPSIS
    Update Doom Emacs and its packages on native Windows.

.DESCRIPTION
    Pulls the Doom core, updates installed packages, and re-syncs the config.
    Use windows/emacs-install.ps1 for first-time setup or repairs.

.PARAMETER NoPull
    Skip 'git pull' of the Doom core; only update packages and sync.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\emacs-update.ps1
#>
[CmdletBinding()]
param(
    [switch]$NoPull
)

$ErrorActionPreference = 'Stop'
$DoomCore = Join-Path $HOME '.emacs.d'
$DoomConfig = Join-Path $env:APPDATA 'doom'
$DoomCli = Join-Path $DoomCore 'bin\doom.ps1'

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

if (-not (Test-Path -LiteralPath $DoomCli)) {
    throw "Doom CLI not found at $DoomCli. Run windows/emacs-install.ps1 first."
}

$env:EMACSDIR = $DoomCore
$env:DOOMDIR = $DoomConfig
[Environment]::SetEnvironmentVariable('EMACSDIR', $DoomCore, 'User')
[Environment]::SetEnvironmentVariable('DOOMDIR', $DoomConfig, 'User')

if (-not $NoPull) {
    Write-Step 'Updating Doom core'
    & git -C $DoomCore pull --ff-only
    if ($LASTEXITCODE -ne 0) {
        throw "git pull failed in $DoomCore. Resolve local changes/divergence, then retry."
    }
}

# sync -u updates every installed package, then synchronizes config, autoloads
# and builds.
Write-Step 'Updating packages and syncing (doom sync -u)'
& $DoomCli sync -u
if ($LASTEXITCODE -ne 0) { throw 'doom sync -u failed.' }

Write-Step 'Done'
Write-Host @'
Doom core and packages are up to date.

  emacs        start the updated build
  doom doctor  verify the install
  doom sync    after editing init.el/packages.el
'@ -ForegroundColor Green
