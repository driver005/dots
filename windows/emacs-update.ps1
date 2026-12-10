#Requires -Version 5.1
<#
.SYNOPSIS
    Update Centaur Emacs and its packages on native Windows.

.DESCRIPTION
    Pulls the Centaur core and upgrades installed packages from the configured
    archives. Configuration lives in dots\emacs\centaur.

.PARAMETER NoPull
    Skip 'git pull' of the Centaur core; only upgrade packages.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\emacs-update.ps1
#>
[CmdletBinding()]
param(
    [switch]$NoPull
)

$ErrorActionPreference = 'Stop'
$EmacsDir = Join-Path $HOME '.emacs.d'

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Find-Emacs {
    $cmd = Get-Command emacs.exe -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $roots = @($env:ProgramFiles, ${env:ProgramFiles(x86)}, (Join-Path $env:LOCALAPPDATA 'Programs'))
    foreach ($root in $roots) {
        if (-not $root -or -not (Test-Path -LiteralPath $root)) { continue }
        $dirs = Get-ChildItem -LiteralPath $root -Directory -Filter 'Emacs*' -ErrorAction SilentlyContinue
        foreach ($dir in $dirs) {
            $candidates = @((Join-Path $dir.FullName 'bin\emacs.exe'))
            $candidates += Get-ChildItem -LiteralPath $dir.FullName -Directory -ErrorAction SilentlyContinue |
                ForEach-Object { Join-Path $_.FullName 'bin\emacs.exe' }
            foreach ($candidate in $candidates) {
                if (Test-Path -LiteralPath $candidate) { return $candidate }
            }
        }
    }
    return $null
}

$emacs = Find-Emacs
if (-not $emacs) { throw 'emacs.exe not found. Run windows/emacs-install.ps1 first.' }
if (-not (Test-Path -LiteralPath (Join-Path $EmacsDir 'init.el'))) {
    throw "Centaur not found at $EmacsDir. Run windows/emacs-install.ps1 first."
}

if (-not $NoPull) {
    Write-Step 'Updating Centaur core'
    & git -C $EmacsDir pull --ff-only
    if ($LASTEXITCODE -ne 0) { throw 'git pull failed in ~/.emacs.d.' }
}

Write-Step 'Upgrading packages'
& $emacs --batch --eval "(progn (require 'package) (package-refresh-contents) (package-upgrade-all))"
if ($LASTEXITCODE -ne 0) { throw 'package upgrade failed.' }

Write-Step 'Done'
Write-Host @'
Centaur and its packages are up to date.

  em           start Emacs via runemacs
  emt          terminal Emacs
'@ -ForegroundColor Green
