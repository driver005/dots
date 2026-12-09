#Requires -Version 5.1
<#
.SYNOPSIS
    Install Doom Emacs and link this repo's Doom config on native Windows.

.DESCRIPTION
    Uses the same layout as the Linux installer: Doom core lives in
    ~\.emacs.doom.d, the private config is linked from this repo into
    %APPDATA%\doom, and DOOMDIR points at it. The Windows build of Emacs is
    installed by setup.ps1 (winget id GNU.Emacs).

.PARAMETER NoSync
    Clone/link only; do not run 'doom sync'.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\emacs-install.ps1
#>
[CmdletBinding()]
param(
    [switch]$NoSync
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$DoomCore = Join-Path $HOME '.emacs.doom.d'
$DoomConfig = Join-Path $env:APPDATA 'doom'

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

    # winget installs GNU Emacs under Program Files (sometimes nested one
    # level deeper); also check per-user installs.
    $roots = @(
        $env:ProgramFiles,
        ${env:ProgramFiles(x86)},
        (Join-Path $env:LOCALAPPDATA 'Programs')
    )
    foreach ($root in $roots) {
        if (-not $root -or -not (Test-Path -LiteralPath $root)) { continue }
        $dirs = Get-ChildItem -LiteralPath $root -Directory -Filter 'Emacs*' -ErrorAction SilentlyContinue
        foreach ($dir in $dirs) {
            $candidates = @(
                (Join-Path $dir.FullName 'bin\emacs.exe')
            )
            $candidates += Get-ChildItem -LiteralPath $dir.FullName -Directory -ErrorAction SilentlyContinue |
                ForEach-Object { Join-Path $_.FullName 'bin\emacs.exe' }
            foreach ($candidate in $candidates) {
                if (Test-Path -LiteralPath $candidate) { return $candidate }
            }
        }
    }
    return $null
}

Write-Step 'Doom Emacs'
$emacs = Find-Emacs
if (-not $emacs) {
    Write-Warning 'emacs.exe not found. Install it with: winget install --id GNU.Emacs -e'
    Write-Warning 'Skipping Doom setup.'
    return
}
$env:EMACS = $emacs
Write-Host "  Emacs: $emacs"
# The GNU Emacs installer does not reliably add its bin dir to PATH when run
# silently through winget, which is why `emacs` is missing in new terminals.
Add-ToUserPath (Split-Path -Parent $emacs)

if (-not (Test-Path -LiteralPath $DoomCore)) {
    Write-Step "Cloning Doom core into $DoomCore"
    & git clone --depth 1 https://github.com/doomemacs/doomemacs $DoomCore
    if ($LASTEXITCODE -ne 0) { throw 'Failed to clone Doom Emacs.' }
}
else {
    Write-Step "Updating Doom core in $DoomCore"
    & git -C $DoomCore pull --ff-only
    if ($LASTEXITCODE -ne 0) { throw "Failed to update Doom Emacs in $DoomCore." }
}

# Emacs prefers ~/.emacs.d over --init-directory when no flag is given, and
# Doom's doctor flags it as a competing config. Move it aside once, keeping a
# backup, so launching plain `emacs` cannot load an old/foreign config.
$conflicts = @(
    (Join-Path $HOME '.emacs.d'),
    (Join-Path $HOME '.config\emacs')
)
foreach ($conflict in $conflicts) {
    if (-not (Test-Path -LiteralPath $conflict)) { continue }
    $item = Get-Item -LiteralPath $conflict -Force
    if ($item.LinkType) { continue }
    $backup = "$conflict.bak.$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())"
    Move-Item -LiteralPath $conflict -Destination $backup
    Write-Warning "Moved conflicting config $conflict to $backup"
}

# Doom's module repo, matching the Linux layout ($DoomCore/sources/doom+).
$DoomModules = Join-Path $DoomCore 'sources\doom+'
if (-not (Test-Path -LiteralPath $DoomModules)) {
    Write-Step "Cloning Doom modules into $DoomModules"
    & git clone --depth 1 https://github.com/doomemacs/modules $DoomModules
    if ($LASTEXITCODE -ne 0) { throw 'Failed to clone Doom modules.' }
}

# PowerShell does not resolve bare names to .ps1 files on PATH, and cmd.exe
# cannot run .ps1 at all. Ship .cmd shims so `doom` and `dm` work everywhere.
$ShimDir = Join-Path $HOME '.local\bin'
New-Item -ItemType Directory -Force -Path $ShimDir | Out-Null
$doomPs1 = Join-Path $DoomCore 'bin\doom.ps1'
$doomShim = @"
@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$doomPs1" %*
"@
Set-Content -Path (Join-Path $ShimDir 'doom.cmd') -Value $doomShim -Encoding ASCII

$dmShim = @"
@echo off
setlocal
set "DOOM_INIT=%USERPROFILE%\.emacs.doom.d"
emacsclient --eval "(+ 1 1)" >nul 2>&1
if errorlevel 1 (
    emacs.exe --init-directory "%DOOM_INIT%" --daemon
    if errorlevel 1 exit /b %errorlevel%
)
emacsclient -c %*
"@
Set-Content -Path (Join-Path $ShimDir 'dm.cmd') -Value $dmShim -Encoding ASCII
Add-ToUserPath $ShimDir

Write-Step "Linking config: $DoomConfig -> $RepoRoot\emacs\doom"
$source = Join-Path $RepoRoot 'emacs\doom'
if (Test-Path -LiteralPath $DoomConfig) {
    $item = Get-Item -LiteralPath $DoomConfig -Force
    if ($item.LinkType) {
        Remove-Item -LiteralPath $DoomConfig -Force
    }
    else {
        $backup = "$DoomConfig.bak.$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())"
        Move-Item -LiteralPath $DoomConfig -Destination $backup
        Write-Host "  Existing config moved to $backup"
    }
}
New-Item -ItemType Junction -Path $DoomConfig -Target $source | Out-Null

# Doom's CLI reads EMACSDIR/DOOMDIR. The core lives in a non-standard place
# (~/.emacs.doom.d instead of ~/.config/emacs or ~/.emacs.d), so persist both;
# tools that don't infer the location from the doom script path need them.
$env:EMACSDIR = $DoomCore
$env:DOOMDIR = $DoomConfig
[Environment]::SetEnvironmentVariable('EMACSDIR', $DoomCore, 'User')
[Environment]::SetEnvironmentVariable('DOOMDIR', $DoomConfig, 'User')

if ($NoSync) {
    Write-Step 'Skipping doom sync (-NoSync)'
    return
}

Write-Step 'Running doom sync (first run installs packages; can take minutes)'
& (Join-Path $DoomCore 'bin\doom.ps1') sync
if ($LASTEXITCODE -ne 0) { throw 'doom sync failed.' }

Write-Step 'Installing nerd-icons fonts (best effort)'
& $emacs --init-directory $DoomCore --batch --eval "(progn (require 'nerd-icons nil t) (when (fboundp 'nerd-icons-install-fonts) (nerd-icons-install-fonts t)))"
if ($LASTEXITCODE -ne 0) {
    Write-Warning 'Font install failed; run M-x nerd-icons-install-fonts inside Emacs.'
}

Write-Step 'Done'
Write-Host 'Start Emacs with: emacs.exe --init-directory %USERPROFILE%\.emacs.doom.d'
