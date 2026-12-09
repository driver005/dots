#Requires -Version 5.1
<#
.SYNOPSIS
    Install Centaur Emacs and link this repo's config on native Windows.

.DESCRIPTION
    Clones Centaur into the standard ~\.emacs.d, installs the two GitHub-only
    packages (tabby.el, agent-shell-dashboard), links the repo's Centaur
    config, and runs a first batch init so use-package installs dependencies.

.PARAMETER NoPackages
    Skip winget font installation.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\emacs-install.ps1
#>
[CmdletBinding()]
param(
    [switch]$NoPackages
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$EmacsDir = Join-Path $HOME '.emacs.d'
$DoomLegacy = Join-Path $HOME '.emacs.doom.d'

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Add-ToUserPath {
    param([string]$Directory)
    if (-not $Directory) { return }
    $current = [Environment]::GetEnvironmentVariable('Path', 'User')
    $parts = @()
    if ($current) { $parts = $current -split ';' | Where-Object { $_ } }
    if ($parts -notcontains $Directory) {
        [Environment]::SetEnvironmentVariable('Path', (@($Directory) + $parts) -join ';', 'User')
        Write-Host "  added to user PATH: $Directory"
    }
    if (($env:Path -split ';') -notcontains $Directory) {
        $env:Path = "$Directory;$env:Path"
    }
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

function Link-File {
    param([string]$Source, [string]$Target)
    if (Test-Path -LiteralPath $Target) {
        $item = Get-Item -LiteralPath $Target -Force
        if (-not $item.LinkType) { Move-Item -LiteralPath $Target -Destination "$Target.bak.$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())" }
        else { Remove-Item -LiteralPath $Target -Force }
    }
    try {
        New-Item -ItemType HardLink -Path $Target -Target $Source -ErrorAction Stop | Out-Null
    }
    catch {
        Copy-Item -LiteralPath $Source -Destination $Target -Force
    }
}

Write-Step 'Emacs'
$emacs = Find-Emacs
if (-not $emacs) {
    Write-Warning 'emacs.exe not found. Install it with: winget install --id GNU.Emacs -e'
    return
}
Write-Host "  Emacs: $emacs"
Add-ToUserPath (Split-Path -Parent $emacs)

if (Test-Path -LiteralPath $DoomLegacy) {
    $backup = "$DoomLegacy.bak.$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())"
    Move-Item -LiteralPath $DoomLegacy -Destination $backup
    Write-Host "  Old Doom core moved to $backup"
}

Write-Step 'Centaur core'
if (Test-Path -LiteralPath (Join-Path $EmacsDir '.git')) {
    & git -C $EmacsDir pull --ff-only
    if ($LASTEXITCODE -ne 0) { throw 'Failed to update Centaur.' }
}
else {
    if (Test-Path -LiteralPath $EmacsDir) {
        Move-Item -LiteralPath $EmacsDir -Destination "$EmacsDir.bak.$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())"
    }
    & git clone --depth 1 https://github.com/seagle0128/.emacs.d.git $EmacsDir
    if ($LASTEXITCODE -ne 0) { throw 'Failed to clone Centaur.' }
}

Write-Step 'GitHub-only packages'
$siteLisp = Join-Path $EmacsDir 'site-lisp'
New-Item -ItemType Directory -Force -Path $siteLisp | Out-Null
$repos = @(
    @{ Url = 'https://github.com/alan-w-255/tabby.el'; Dir = 'tabby' },
    @{ Url = 'https://github.com/wandersoncferreira/agent-shell-dashboard'; Dir = 'agent-shell-dashboard' }
)
foreach ($repo in $repos) {
    $dir = Join-Path $siteLisp $repo.Dir
    if (Test-Path -LiteralPath (Join-Path $dir '.git')) {
        & git -C $dir pull --ff-only
    }
    else {
        & git clone --depth 1 $repo.Url $dir
        if ($LASTEXITCODE -ne 0) { throw "Failed to clone $($repo.Url)" }
    }
}

Write-Step 'Linking repo config'
$centaurDir = Join-Path $EmacsDir 'centaur'
if (Test-Path -LiteralPath $centaurDir) { Remove-Item -LiteralPath $centaurDir -Recurse -Force }
New-Item -ItemType Junction -Path $centaurDir -Target (Join-Path $RepoRoot 'emacs\centaur') | Out-Null
Link-File (Join-Path $RepoRoot 'emacs\centaur\custom.el') (Join-Path $EmacsDir 'custom.el')
Link-File (Join-Path $RepoRoot 'emacs\centaur\custom-post.el') (Join-Path $EmacsDir 'custom-post.el')

Write-Step 'First init (installs packages; can take minutes)'
$env:HOME = $HOME
& $emacs --batch --eval '(princ "centaur init ok\n")'
if ($LASTEXITCODE -ne 0) { throw 'Centaur init failed.' }

if (-not $NoPackages) {
    Write-Step 'Ensuring the Nerd Font is installed'
    $fontId = 'DEVCOM.JetBrainsMonoNerdFont'
    $fontFiles = @(Get-ChildItem -LiteralPath (Join-Path $env:WINDIR 'Fonts') -Filter '*JetBrains*' -ErrorAction SilentlyContinue)
    if (-not $fontFiles) {
        & winget install --id $fontId -e --source winget --accept-package-agreements --accept-source-agreements --silent
    }
}

Write-Step 'Windows launchers'
$ShimDir = Join-Path $HOME '.local\bin'
New-Item -ItemType Directory -Force -Path $ShimDir | Out-Null
$emacsDir = Split-Path -Parent $emacs
$runemacs = Join-Path $emacsDir 'runemacs.exe'
if (-not (Test-Path -LiteralPath $runemacs)) { $runemacs = $emacs }

$dmShim = @"
@echo off
start "" "$runemacs" %*
"@
Set-Content -Path (Join-Path $ShimDir 'dm.cmd') -Value $dmShim -Encoding ASCII
Remove-Item -LiteralPath (Join-Path $ShimDir 'doom.cmd') -Force -ErrorAction SilentlyContinue
Add-ToUserPath $ShimDir

Write-Step 'Done'
Write-Host @'
Centaur is installed in %USERPROFILE%\.emacs.d.

  emacs        start Emacs
  dm           start Emacs via runemacs (no console)

First launch may still install a few packages. Configuration lives in
dots\emacs\centaur (custom.el, custom-post.el, keys.el, ai/, extra.el).
'@ -ForegroundColor Green
