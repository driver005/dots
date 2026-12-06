#Requires -Version 5.1
<#
.SYNOPSIS
    Install and link the dotfiles on native Windows.

.DESCRIPTION
    Installs the core CLI tools with winget, then links the repo configs into
    the locations the Windows builds of Neovim, Helix, Nushell, Alacritty and
    PowerShell expect. Directory links are junctions, file links are hardlinks,
    so edits in the repo are live and no admin rights or Developer Mode are
    required. Falls back to copying when a link cannot be created.

.PARAMETER NoPackages
    Skip winget package installation.

.PARAMETER SkipTerminal
    Do not touch Windows Terminal settings.json.

.PARAMETER CopyConfigs
    Copy configs instead of linking them.

.PARAMETER SyncPlugins
    Run LazyVim's headless plugin sync after linking.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\setup.ps1

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\setup.ps1 -NoPackages -SyncPlugins
#>
[CmdletBinding()]
param(
    [switch]$NoPackages,
    [switch]$SkipTerminal,
    [switch]$CopyConfigs,
    [switch]$SyncPlugins
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$HomeDir = $HOME

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Test-Command {
    param([string]$Name)
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

function Install-DotPackage {
    param(
        [string]$Id,
        [string]$Name,
        [switch]$Optional
    )

    $listed = & winget list --id $Id -e --accept-source-agreements 2>$null
    if ($LASTEXITCODE -eq 0 -and ($listed -join "`n") -match [regex]::Escape($Id)) {
        Write-Host "   $Name already installed"
        return
    }

    Write-Host "   installing $Name ($Id)"
    & winget install --id $Id -e --source winget `
        --accept-package-agreements --accept-source-agreements --silent
    if ($LASTEXITCODE -ne 0) {
        $message = "winget could not install $Name ($Id)"
        if ($Optional) { Write-Warning $message } else { throw $message }
    }
}

function Set-DotLink {
    param(
        [Parameter(Mandatory)][string]$Source,
        [Parameter(Mandatory)][string]$Target,
        [switch]$Directory
    )

    if (-not (Test-Path -LiteralPath $Source)) {
        Write-Warning "missing source: $Source"
        return
    }

    $existing = Get-Item -LiteralPath $Target -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType) {
            # Junction/symlink/hardlink we own: remove only the link itself.
            # Never use Remove-Item -Recurse on a junction: PS 5.1 follows it
            # and deletes the target's contents.
            if ($existing.LinkType -eq 'Junction' -or
                ($existing.LinkType -eq 'SymbolicLink' -and $existing.PSIsContainer)) {
                [System.IO.Directory]::Delete($Target)
            }
            else {
                Remove-Item -LiteralPath $Target -Force
            }
        }
        else {
            $backup = "$Target.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
            Move-Item -LiteralPath $Target -Destination $backup
            Write-Host "   backed up $Target -> $backup"
        }
    }

    $parent = Split-Path -Parent $Target
    if ($parent) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }

    if ($CopyConfigs) {
        Copy-Item -LiteralPath $Source -Destination $Target -Recurse -Force
        Write-Host "   copied $Target"
        return
    }

    try {
        if ($Directory) {
            New-Item -ItemType Junction -Path $Target -Target $Source | Out-Null
        }
        else {
            New-Item -ItemType HardLink -Path $Target -Target $Source | Out-Null
        }
        Write-Host "   linked $Target -> $Source"
    }
    catch {
        Copy-Item -LiteralPath $Source -Destination $Target -Recurse -Force
        Write-Warning "link failed for $Target; copied instead"
    }
}

function Update-WindowsTerminalSettings {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json'),
        (Join-Path $env:LOCALAPPDATA 'Packages\Microsoft.WindowsTerminalPreview_8wekyb3d8bbwe\LocalState\settings.json'),
        (Join-Path $env:LOCALAPPDATA 'Microsoft\Windows Terminal\settings.json')
    )
    $settingsPath = $candidates | Where-Object { Test-Path -LiteralPath $_ } | Select-Object -First 1
    if (-not $settingsPath) {
        Write-Warning 'Windows Terminal settings.json not found; skipping.'
        return
    }

    try {
        $settings = Get-Content -LiteralPath $settingsPath -Raw | ConvertFrom-Json
    }
    catch {
        Write-Warning "could not parse $settingsPath (JSONC/comments?); skipping. Add windows/terminal.fragment.json manually."
        return
    }

    # Older/simpler settings files may not have these properties at all;
    # assigning a missing property on a PSCustomObject throws.
    if (-not $settings.PSObject.Properties['schemes']) {
        $settings | Add-Member -NotePropertyName schemes -NotePropertyValue @()
    }
    if (-not $settings.PSObject.Properties['profiles'] -or $settings.profiles -is [string]) {
        $settings | Add-Member -NotePropertyName profiles -Force -NotePropertyValue (
            [pscustomobject]@{ defaults = [pscustomobject]@{}; list = @() }
        )
    }
    if (-not $settings.profiles.PSObject.Properties['list']) {
        $settings.profiles | Add-Member -NotePropertyName list -NotePropertyValue @()
    }

    $schemeName = 'Catppuccin Mocha (dots)'
    $scheme = [pscustomobject]@{
        name                = $schemeName
        background          = '#1E1D2F'
        foreground          = '#D9E0EE'
        cursorColor         = '#F5E0DC'
        selectionBackground = '#575268'
        black               = '#6E6C7E'
        red                 = '#F28FAD'
        green               = '#ABE9B3'
        yellow              = '#FAE3B0'
        blue                = '#96CDFB'
        purple              = '#F5C2E7'
        cyan                = '#89DCEB'
        white               = '#D9E0EE'
        brightBlack         = '#988BA2'
        brightRed           = '#F28FAD'
        brightGreen         = '#ABE9B3'
        brightYellow        = '#FAE3B0'
        brightBlue          = '#96CDFB'
        brightPurple        = '#F5C2E7'
        brightCyan          = '#89DCEB'
        brightWhite         = '#D9E0EE'
    }

    $schemeNames = @($settings.schemes | Where-Object { $_ } | ForEach-Object { $_.name })
    if ($schemeNames -notcontains $schemeName) {
        $settings.schemes = @(@($settings.schemes | Where-Object { $_ }) + $scheme)
    }

    $profiles = @($settings.profiles.list | Where-Object { $_ })
    $profileName = 'Nushell (dots)'
    if (($profiles | ForEach-Object { $_.name }) -notcontains $profileName) {
        $nuProfile = [pscustomobject]@{
            guid           = '{' + ([guid]::NewGuid().ToString()) + '}'
            name           = $profileName
            commandline    = 'nu.exe'
            startingDirectory = '%USERPROFILE%'
            colorScheme    = $schemeName
            font           = [pscustomobject]@{ face = 'FiraCode Nerd Font'; size = 12 }
            padding        = '4, 4, 4, 4'
            opacity        = 95
            useAcrylic     = $false
        }
        $settings.profiles.list = @($profiles + $nuProfile)
    }

    $pwshName = 'PowerShell 7 (dots)'
    $profiles = @($settings.profiles.list | Where-Object { $_ })
    if (($profiles | ForEach-Object { $_.name }) -notcontains $pwshName) {
        $pwshProfile = [pscustomobject]@{
            guid           = '{' + ([guid]::NewGuid().ToString()) + '}'
            name           = $pwshName
            commandline    = 'pwsh.exe -NoLogo'
            startingDirectory = '%USERPROFILE%'
            colorScheme    = $schemeName
            font           = [pscustomobject]@{ face = 'FiraCode Nerd Font'; size = 12 }
            padding        = '4, 4, 4, 4'
        }
        $settings.profiles.list = @($profiles + $pwshProfile)
    }

    $backup = "$settingsPath.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Copy-Item -LiteralPath $settingsPath -Destination $backup
    $json = $settings | ConvertTo-Json -Depth 100
    [System.IO.File]::WriteAllText($settingsPath, $json, [System.Text.UTF8Encoding]::new($false))
    Write-Host "   updated Windows Terminal settings (backup: $backup)"
}

Write-Step "Dotfiles repo: $RepoRoot"

if (-not $NoPackages) {
    Write-Step 'Installing packages with winget'
    if (-not (Test-Command winget)) {
        throw 'winget not found. Install App Installer from Microsoft Store, or rerun with -NoPackages.'
    }

    $packages = @(
        @{ Id = 'Git.Git'; Name = 'Git' },
        @{ Id = 'Microsoft.PowerShell'; Name = 'PowerShell 7' },
        @{ Id = 'Neovim.Neovim'; Name = 'Neovim' },
        @{ Id = 'Nushell.Nushell'; Name = 'Nushell' },
        @{ Id = 'Starship.Starship'; Name = 'Starship' },
        @{ Id = 'BurntSushi.ripgrep.MSVC'; Name = 'ripgrep' },
        @{ Id = 'sharkdp.fd'; Name = 'fd' },
        @{ Id = 'junegunn.fzf'; Name = 'fzf' },
        @{ Id = 'ajeetdsouza.zoxide'; Name = 'zoxide' },
        @{ Id = 'Microsoft.WindowsTerminal'; Name = 'Windows Terminal'; Optional = $true },
        @{ Id = 'Helix.Helix'; Name = 'Helix'; Optional = $true },
        @{ Id = 'Alacritty.Alacritty'; Name = 'Alacritty'; Optional = $true },
        @{ Id = 'LLVM.LLVM'; Name = 'LLVM/clangd'; Optional = $true },
        @{ Id = 'charmbracelet.glow'; Name = 'glow'; Optional = $true },
        @{ Id = 'OpenJS.NodeJS.LTS'; Name = 'Node.js LTS'; Optional = $true },
        @{ Id = 'DEVCOM.FiraCodeNerdFont'; Name = 'FiraCode Nerd Font'; Optional = $true }
    )

    foreach ($pkg in $packages) {
        $isOptional = $false
        if ($pkg.ContainsKey('Optional')) { $isOptional = [bool]$pkg.Optional }
        Install-DotPackage -Id $pkg.Id -Name $pkg.Name -Optional:$isOptional
    }

    # Pick up newly installed binaries in this session.
    $machinePath = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = "$machinePath;$userPath;$env:Path"
}

Write-Step 'Linking configuration'
[Environment]::SetEnvironmentVariable('DOTFILES', $RepoRoot, 'User')
$env:DOTFILES = $RepoRoot

$configDir = Join-Path $HomeDir '.config'
$appData = $env:APPDATA
$localAppData = $env:LOCALAPPDATA

# Starship: both the default file and the repo's starship/ folder (Nushell
# config points at .config/starship/starship.toml, matching the Linux stow).
Set-DotLink -Source (Join-Path $RepoRoot 'starship\starship.toml') `
    -Target (Join-Path $configDir 'starship.toml')
Set-DotLink -Source (Join-Path $RepoRoot 'starship') `
    -Target (Join-Path $configDir 'starship') -Directory

# Neovim on Windows reads %LOCALAPPDATA%\nvim. Plugin/runtime data stays in
# the standard %LOCALAPPDATA%\nvim-data, outside the repo.
Set-DotLink -Source (Join-Path $RepoRoot 'nvim') `
    -Target (Join-Path $localAppData 'nvim') -Directory

# Helix reads %APPDATA%\helix.
Set-DotLink -Source (Join-Path $RepoRoot 'helix') `
    -Target (Join-Path $appData 'helix') -Directory

# Alacritty reads %APPDATA%\alacritty\alacritty.toml.
Set-DotLink -Source (Join-Path $RepoRoot 'alacritty') `
    -Target (Join-Path $appData 'alacritty') -Directory

# Nushell writes history/plugin state into %APPDATA%\nushell, so link the two
# config files instead of the whole directory to keep runtime files out of git.
$nuConfigDir = Join-Path $appData 'nushell'
New-Item -ItemType Directory -Force -Path $nuConfigDir | Out-Null
Set-DotLink -Source (Join-Path $RepoRoot 'nushell\config.nu') `
    -Target (Join-Path $nuConfigDir 'config.nu')
Set-DotLink -Source (Join-Path $RepoRoot 'nushell\env.nu') `
    -Target (Join-Path $nuConfigDir 'env.nu')

# PowerShell profile: link it for both Windows PowerShell 5.1 and PS7 so it
# works regardless of which shell launched setup.ps1.
$documents = [Environment]::GetFolderPath('MyDocuments')
if (-not $documents) { $documents = Join-Path $HOME 'Documents' }
$profileTargets = @(
    (Join-Path $documents 'PowerShell\profile.ps1'),
    (Join-Path $documents 'WindowsPowerShell\profile.ps1')
)
foreach ($profileTarget in $profileTargets) {
    Set-DotLink -Source (Join-Path $RepoRoot 'windows\profile.ps1') `
        -Target $profileTarget
}

# Notes directory for tdo/NOTES_DIR.
New-Item -ItemType Directory -Force -Path (Join-Path $HomeDir 'notes') | Out-Null

if (-not $SkipTerminal) {
    Write-Step 'Updating Windows Terminal'
    Update-WindowsTerminalSettings
}

if ($SyncPlugins) {
    Write-Step 'Syncing Neovim plugins'
    if (Test-Command nvim) {
        & nvim --headless '+Lazy! sync' +qa
    }
    else {
        Write-Warning 'nvim not found; skipping plugin sync.'
    }
}

Write-Step 'Done'
Write-Host @'
Open a new terminal tab, then verify:

  nvim --version
  nu --version
  starship --version
  nvim          # then :checkhealth

Linux-only pieces (tmux, kitty, systemd services, hibernation) are not
installed here. Use WSL2 for those; see windows/README.md.
'@ -ForegroundColor Green
