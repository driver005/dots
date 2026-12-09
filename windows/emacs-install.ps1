#Requires -Version 5.1
<#
.SYNOPSIS
    Install Doom Emacs and link this repo's Doom config on native Windows.

.DESCRIPTION
    Installs Doom into the standard location (~\.emacs.d) so plain `emacs`
    loads it without --init-directory, links this repo's config into
    %APPDATA%\doom, and points EMACSDIR/DOOMDIR at both. A previous
    ~\.emacs.doom.d install is migrated automatically.

.PARAMETER NoSync
    Clone/link only; do not run 'doom sync'.

.PARAMETER Reinstall
    Run 'doom install --force' even when the core already exists.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\emacs-install.ps1
#>
[CmdletBinding()]
param(
    [switch]$NoSync,
    [switch]$Reinstall,
    [switch]$DisableSmartAppControl
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$DoomCore = Join-Path $HOME '.emacs.d'
$LegacyCore = Join-Path $HOME '.emacs.doom.d'
$DoomConfig = Join-Path $env:APPDATA 'doom'

function Test-Admin {
    $id = [Security.Principal.WindowsIdentity]::GetCurrent()
    return ([Security.Principal.WindowsPrincipal]$id).IsInRole(
        [Security.Principal.WindowsBuiltInRole]::Administrator)
}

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

    $roots = @(
        $env:ProgramFiles,
        ${env:ProgramFiles(x86)},
        (Join-Path $env:LOCALAPPDATA 'Programs')
    )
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

function Test-DoomCore {
    param([string]$Directory)
    return (Test-Path -LiteralPath (Join-Path $Directory 'bin\doom')) -and
           (Test-Path -LiteralPath (Join-Path $Directory 'lisp\doom.el'))
}

function Backup-Config {
    param([string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) { return }
    $backup = "$Path.bak.$([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())"
    Move-Item -LiteralPath $Path -Destination $backup
    Write-Warning "Moved competing config $Path to $backup"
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

# Smart App Control terminates unsigned binaries regardless of Defender
# exclusions. Report it before spending time on Doom setup.
try {
    $sac = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy' `
                -Name VerifiedAndReputablePolicyState -ErrorAction Stop).VerifiedAndReputablePolicyState
}
catch { $sac = 0 }
if ($sac -eq 1) {
    if ($DisableSmartAppControl) {
        if (-not (Test-Admin)) {
            Write-Warning 'Disabling Smart App Control needs an administrator shell. Right-click PowerShell > Run as administrator, then re-run.'
            return
        }
        try {
            Set-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy' `
                -Name VerifiedAndReputablePolicyState -Value 0 -ErrorAction Stop
            # Docs/tests show the value alone is not applied until CiTool refreshes
            # policy. It prompts for Enter, hence the piped newline.
            $ciTool = Get-Command CiTool.exe -ErrorAction SilentlyContinue
            if ($ciTool) {
                cmd /c "echo. | CiTool.exe -r" | Out-Null
            }
            $state = (Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\CI\Policy' `
                        -Name VerifiedAndReputablePolicyState -ErrorAction SilentlyContinue).VerifiedAndReputablePolicyState
            if ($state -eq 0) {
                Write-Warning 'Smart App Control is now off. Current Windows 11 builds apply it immediately; older builds may need a restart.'
                Write-Warning 'Re-run this installer to finish Doom setup.'
            }
            else {
                Write-Warning "Smart App Control is still state '$state'. Use Windows Security > App & browser control > Smart App Control > Off, or reboot and retry."
            }
        }
        catch {
            Write-Warning "Could not change Smart App Control: $($_.Exception.Message)"
            Write-Warning 'It may be enforced by policy (Intune/AppLocker); contact IT for an exception.'
        }
        return
    }
    Write-Warning 'Smart App Control is ON. It terminates unsigned Emacs binaries; Defender exclusions cannot bypass it.'
    Write-Warning 'Re-run this script as administrator with -DisableSmartAppControl to turn it off.'
    Write-Warning 'Doom setup continues, but runemacs.exe may keep getting shut down.'
}

$emacsDir = Split-Path -Parent $emacs
$runemacs = Join-Path $emacsDir 'runemacs.exe'
if (-not (Test-Path -LiteralPath $runemacs)) { $runemacs = $emacs }
foreach ($binary in @($emacs, $runemacs, (Join-Path $emacsDir 'emacsclient.exe'))) {
    if (Test-Path -LiteralPath $binary) {
        Unblock-File -LiteralPath $binary -ErrorAction SilentlyContinue
    }
}

# ~/.emacs.d is the standard Doom location. Use it unless it already holds a
# non-Doom config; migrate the old non-standard ~/.emacs.doom.d install.
if (Test-Path -LiteralPath $DoomCore) {
    if (-not (Test-DoomCore $DoomCore)) { Backup-Config $DoomCore }
}
$coreMigrated = $false
if (-not (Test-Path -LiteralPath $DoomCore) -and (Test-Path -LiteralPath $LegacyCore)) {
    Write-Step "Migrating $LegacyCore -> $DoomCore"
    Move-Item -LiteralPath $LegacyCore -Destination $DoomCore
    $coreMigrated = $true
}

# Init files and the XDG config take precedence over ~/.emacs.d/init.el.
foreach ($path in @((Join-Path $HOME '.emacs'), (Join-Path $HOME '.emacs.el'), (Join-Path $HOME '.config\emacs'))) {
    Backup-Config $path
}

$freshCore = -not (Test-Path -LiteralPath $DoomCore)
if ($freshCore) {
    Write-Step "Cloning Doom core into $DoomCore"
    & git clone --depth 1 https://github.com/doomemacs/doomemacs $DoomCore
    if ($LASTEXITCODE -ne 0) { throw 'Failed to clone Doom Emacs.' }
}
else {
    Write-Step "Updating Doom core in $DoomCore"
    & git -C $DoomCore pull --ff-only
    if ($LASTEXITCODE -ne 0) { throw "Failed to update Doom Emacs in $DoomCore." }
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

# dm always starts a GUI frame with runemacs.exe. Doom's daemon on Windows
# either prints startup output into the console or creates no frame at all,
# so daemon/emacsclient is not used here.
$dmShim = @"
@echo off
start "" "$runemacs" --init-directory "%USERPROFILE%\.emacs.d" %*
"@
Set-Content -Path (Join-Path $ShimDir 'dm.cmd') -Value $dmShim -Encoding ASCII
Add-ToUserPath $ShimDir
Add-ToUserPath (Join-Path $DoomCore 'bin')
Add-ToUserPath (Split-Path -Parent $emacs)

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

# Doom reads EMACSDIR/DOOMDIR. Both are standard now, but persist them so
# emacsclient and other tools never guess.
$env:EMACSDIR = $DoomCore
$env:DOOMDIR = $DoomConfig
[Environment]::SetEnvironmentVariable('EMACSDIR', $DoomCore, 'User')
[Environment]::SetEnvironmentVariable('DOOMDIR', $DoomConfig, 'User')

if ($NoSync) {
    Write-Step 'Skipping doom sync (-NoSync)'
    return
}

# straight.el caches absolute build paths. After moving the core from
# ~/.emacs.doom.d, those caches point at the old directory, so packages look
# installed but cannot be loaded (dape, doom-themes, ...). Rebuild in that case.
$staleCache = $coreMigrated
if (-not $staleCache) {
    $cache = Get-ChildItem -Path (Join-Path $DoomCore '.local\straight') -Filter 'build-*-cache.el' -ErrorAction SilentlyContinue
    foreach ($file in $cache) {
        if (Select-String -LiteralPath $file.FullName -Pattern '\.emacs\.doom\.d' -Quiet) {
            $staleCache = $true
        }
    }
}

$doomCli = Join-Path $DoomCore 'bin\doom.ps1'
if ($freshCore -or $Reinstall) {
    # First install (or -Reinstall): doom install creates everything Doom expects (profiles,
    # package tree, autoloads). --no-config keeps this repo's DOOMDIR untouched;
    # --no-env avoids a Windows shell-env snapshot.
    Write-Step 'Running doom install (first-time setup; can take minutes)'
    & $doomCli install --force --no-config --no-env
    if ($LASTEXITCODE -ne 0) { throw 'doom install failed.' }
}
elseif ($staleCache) {
    Write-Step 'Rebuilding packages for the new core path (doom sync -b)'
    & $doomCli sync -b
    if ($LASTEXITCODE -ne 0) { throw 'doom sync -b failed.' }
}
else {
    Write-Step 'Running doom sync'
    & $doomCli sync
    if ($LASTEXITCODE -ne 0) { throw 'doom sync failed.' }
}

$doomThemes = Join-Path $DoomCore '.local\straight\repos\doom-themes'
if (-not (Test-Path -LiteralPath $doomThemes)) {
    Write-Warning 'doom-themes is missing after sync; the doom-one theme will not load until it is installed (re-run doom sync).'
}

# doom sync can finish without installing a GitHub-hosted package (network /
# clone blocked). dape backs :tools debugger; retry its clone explicitly.
$dapeRepo = Join-Path $DoomCore '.local\straight\repos\dape'
if (-not (Test-Path -LiteralPath (Join-Path $dapeRepo 'dape.el'))) {
    Write-Warning 'dape is missing after sync; cloning it directly and re-syncing.'
    if (-not (Test-Path -LiteralPath $dapeRepo)) {
        & git clone --depth 1 https://github.com/svaante/dape $dapeRepo
    }
    & (Join-Path $DoomCore 'bin\doom.ps1') sync
    if (-not (Test-Path -LiteralPath (Join-Path $dapeRepo 'dape.el'))) {
        Write-Warning 'dape still missing; :tools debugger will be unavailable until GitHub is reachable.'
    }
}

function Get-InstalledNerdFontFiles {
    return @(
        (Get-ChildItem -LiteralPath (Join-Path $env:WINDIR 'Fonts') -Filter '*JetBrains*' -ErrorAction SilentlyContinue),
        (Get-ChildItem -LiteralPath (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts') -Filter '*JetBrains*' -ErrorAction SilentlyContinue)
    )
}

function Install-NerdFontFromGitHub {
    # Per-user install: download the Nerd Fonts release, copy TTFs into the
    # user font directory, register them in HKCU, and activate them for the
    # current session. No admin rights required.
    $zip = Join-Path $env:TEMP 'JetBrainsMonoNerdFont.zip'
    $staging = Join-Path $env:TEMP 'JetBrainsMonoNerdFont'
    Write-Host '  downloading JetBrainsMono Nerd Font...'
    Invoke-WebRequest -Uri 'https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip' `
        -OutFile $zip -UseBasicParsing
    if (Test-Path -LiteralPath $staging) { Remove-Item -LiteralPath $staging -Recurse -Force }
    Expand-Archive -LiteralPath $zip -DestinationPath $staging -Force

    $fontDir = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
    New-Item -ItemType Directory -Force -Path $fontDir | Out-Null
    $registry = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
    New-Item -Path $registry -Force | Out-Null

    if (-not ('Win32.Gdi32' -as [type])) {
        Add-Type -Namespace Win32 -Name Gdi32 -MemberDefinition @'
[DllImport("gdi32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
public static extern int AddFontResourceW(string lpFileName);
'@
    }

    foreach ($ttf in Get-ChildItem -LiteralPath $staging -Filter '*.ttf') {
        $target = Join-Path $fontDir $ttf.Name
        Copy-Item -LiteralPath $ttf.FullName -Destination $target -Force
        New-ItemProperty -Path $registry -Name "$($ttf.BaseName) (TrueType)" `
            -Value $target -PropertyType String -Force | Out-Null
        [void][Win32.Gdi32]::AddFontResourceW($target)
    }
    Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
    Remove-Item -LiteralPath $staging -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Step 'Ensuring the Nerd Font is installed'
# This is the font Doom is configured to use on Windows; icons come from the
# same patched font because nerd-icons-install-fonts cannot install on Windows.
$fontId = 'DEVCOM.JetBrainsMonoNerdFont'
if (-not (Get-InstalledNerdFontFiles)) {
    $fontList = & winget list --id $fontId -e --accept-source-agreements 2>$null
    if (-not (($fontList -join "`n") -match 'JetBrainsMono')) {
        & winget install --id $fontId -e --source winget --accept-package-agreements --accept-source-agreements --silent
    }
}
if (-not (Get-InstalledNerdFontFiles)) {
    Write-Warning 'winget font install did not produce files; falling back to a per-user install.'
    try { Install-NerdFontFromGitHub }
    catch { Write-Warning "Font download failed: $($_.Exception.Message)" }
}
if (Get-InstalledNerdFontFiles) {
    Write-Host '  JetBrainsMono Nerd Font is installed.'
}
else {
    Write-Warning 'JetBrainsMono Nerd Font could not be installed automatically.'
    Write-Warning 'Download it from https://www.nerdfonts.com/font-downloads and install manually.'
}

Write-Step 'Done'
Write-Host @'
Doom is installed in the standard location. Open a new terminal first so
PATH and EMACSDIR/DOOMDIR are loaded, then:

  emacs                 start Doom (GUI)
  runemacs              start Doom without a console window
  dm                    connect to the daemon, starting it if needed
  doom doctor           check the install
  doom sync             after editing init.el/packages.el
  doom upgrade          update Doom and its packages

Paths:

  Doom core       %USERPROFILE%\.emacs.d
  Doom config     %APPDATA%\doom  ->  dots\emacs\doom
  Doom CLI        %USERPROFILE%\.emacs.d\bin\doom.ps1  (doom.cmd shim)

Daemon (optional; dm never uses it on Windows):

  emacsclient --eval "(kill-emacs)"      stop a running daemon
  emacs.exe --init-directory "%USERPROFILE%\.emacs.d" --daemon
                                         start one manually

If runemacs.exe is blocked ("Ein Teil dieser App wurde blockiert"), that is
Windows Smart App Control, not Doom. Exclusions cannot bypass it; turn SAC
off (admin + reboot).

If PowerShell blocks the profile ("running scripts is disabled"), allow
local scripts once:

  Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
  Unblock-File "$HOME\Documents\WindowsPowerShell\profile.ps1"
  Unblock-File "$HOME\Documents\PowerShell\profile.ps1"

If Emacs opens a vanilla splash screen, an old daemon or a competing
config is still winning: kill the daemon, confirm only ~/.emacs.d exists,
and re-run doom doctor.
'@ -ForegroundColor Green
