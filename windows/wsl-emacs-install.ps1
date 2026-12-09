#Requires -Version 5.1
<#
.SYNOPSIS
    Install Doom Emacs inside WSL2 and create Windows launchers.

.DESCRIPTION
    Smart App Control inspects Windows executables only; processes inside WSL2
    are Linux binaries and are not blocked. This installs Emacs + Doom in a
    WSL distribution, links this repo's Doom config, and writes wemacs.cmd /
    wemacs-tui.cmd shims.

.PARAMETER Distro
    WSL distribution to use. Defaults to the first installed one.

.PARAMETER SkipPackages
    Do not install Emacs/git/ripgrep inside the distribution.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\wsl-emacs-install.ps1
#>
[CmdletBinding()]
param(
    [string]$Distro,
    [switch]$SkipPackages
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Test-Command {
    param([string]$Name)
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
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

if (-not (Test-Command 'wsl.exe')) {
    Write-Warning 'wsl.exe not found. Install it first: wsl --install -d Ubuntu'
    return
}

$distros = @(& wsl.exe -l -q 2>$null |
    ForEach-Object { ($_ -replace "`0", '').Trim() } |
    Where-Object { $_ })
if (-not $distros) {
    Write-Warning 'No WSL distribution installed. Run: wsl --install -d Ubuntu'
    return
}
if (-not $Distro) { $Distro = $distros[0] }
Write-Step "Using WSL distribution: $Distro"

function Invoke-Wsl {
    param([Parameter(ValueFromRemainingArguments = $true)][string[]]$Arguments)
    & wsl.exe -d $Distro @Arguments
    if ($LASTEXITCODE -ne 0) { throw "WSL command failed: wsl -d $Distro $($Arguments -join ' ')" }
}

if (-not $SkipPackages) {
    Write-Step 'Installing Emacs and build tools inside WSL'
    $osId = (& wsl.exe -d $Distro -- sh -lc ". /etc/os-release && echo \$ID" | Out-String).Trim()
    switch ($osId) {
        'ubuntu' { Invoke-Wsl @('-u', 'root', '--', 'bash', '-lc', 'apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y emacs git ripgrep fd-find build-essential') }
        'debian' { Invoke-Wsl @('-u', 'root', '--', 'bash', '-lc', 'apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y emacs git ripgrep fd-find build-essential') }
        'arch' { Invoke-Wsl @('-u', 'root', '--', 'bash', '-lc', 'pacman -Sy --noconfirm --needed emacs git ripgrep fd') }
        default { Write-Warning "Unknown distro '$osId'; install emacs, git, ripgrep manually inside WSL." }
    }
}

Write-Step 'Cloning Doom core inside WSL'
Invoke-Wsl @('--', 'bash', '-lc', 'if [ ! -d "$HOME/.emacs.d" ]; then git clone --depth 1 https://github.com/doomemacs/doomemacs "$HOME/.emacs.d"; else git -C "$HOME/.emacs.d" pull --ff-only; fi')

Write-Step 'Linking this repo''s Doom config'
$repoWsl = (& wsl.exe -d $Distro -- wslpath -a "$RepoRoot" | Out-String).Trim()
if (-not $repoWsl) { throw 'Could not translate the repo path to a WSL path.' }
$configWsl = "$repoWsl/emacs/doom"
Invoke-Wsl @('--', 'bash', '-lc', "mkdir -p ~/.config && if [ -e ~/.config/doom ] && [ ! -L ~/.config/doom ]; then mv ~/.config/doom ~/.config/doom.bak.$(date +%s); fi && ln -sfn '$configWsl' ~/.config/doom")

Write-Step 'Running doom sync inside WSL (first run installs packages)'
Invoke-Wsl @('--', 'bash', '-lc', '~/.emacs.d/bin/doom sync')

Write-Step 'Creating Windows launchers'
$ShimDir = Join-Path $HOME '.local\bin'
New-Item -ItemType Directory -Force -Path $ShimDir | Out-Null

# GUI via WSLg (Windows 11). wslg exports DISPLAY automatically.
$guiShim = @"
@echo off
wsl.exe -d $Distro -- bash -lc "emacs %*"
"@
Set-Content -Path (Join-Path $ShimDir 'wemacs.cmd') -Value $guiShim -Encoding ASCII

# Terminal Emacs for Windows Terminal.
$tuiShim = @"
@echo off
wsl.exe -d $Distro -- bash -lc "emacs -nw %*"
"@
Set-Content -Path (Join-Path $ShimDir 'wemacs-tui.cmd') -Value $tuiShim -Encoding ASCII

Add-ToUserPath $ShimDir

Write-Step 'Done'
Write-Host @'
Open a new terminal, then:

  wemacs        graphical Emacs from WSL (WSLg, Windows 11)
  wemacs-tui    terminal Emacs inside Windows Terminal

Smart App Control does not inspect Linux processes, so nothing is blocked.
The Doom config lives in the repo and is linked into ~/.config/doom inside WSL.
If WSLg is unavailable (Windows 10), install an X server and set DISPLAY.
'@ -ForegroundColor Green
