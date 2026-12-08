#Requires -Version 5.1
<#
.SYNOPSIS
    Remove software installed by this dotfiles repo on native Windows.

.DESCRIPTION
    Prompts first: remove specific packages by name, or every package this
    repo tracks. Nothing is removed without confirmation, and dotfiles/configs
    are never touched. Bootstrap tools (Git, PowerShell) are excluded from
    -All on purpose.

.PARAMETER All
    Remove every installed package from this repo's manifest.

.PARAMETER Package
    One or more winget ids or manifest names to remove.

.PARAMETER List
    Show which manifest packages are installed.

.PARAMETER DryRun
    Print the winget commands without running them.

.EXAMPLE
    pwsh -File .\windows\remove-software.ps1
    pwsh -File .\windows\remove-software.ps1 -Package Alacritty
    pwsh -File .\windows\remove-software.ps1 -All
#>
[CmdletBinding()]
param(
    [switch]$All,
    [string[]]$Package,
    [switch]$List,
    [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

$Manifest = @(
    @{ Id = 'Alacritty.Alacritty'; Name = 'Alacritty' },
    @{ Id = 'GNU.Emacs'; Name = 'Emacs' },
    @{ Id = 'Neovim.Neovim'; Name = 'Neovim' },
    @{ Id = 'Nushell.Nushell'; Name = 'Nushell' },
    @{ Id = 'Starship.Starship'; Name = 'Starship' },
    @{ Id = 'BurntSushi.ripgrep.MSVC'; Name = 'ripgrep' },
    @{ Id = 'sharkdp.fd'; Name = 'fd' },
    @{ Id = 'junegunn.fzf'; Name = 'fzf' },
    @{ Id = 'ajeetdsouza.zoxide'; Name = 'zoxide' },
    @{ Id = 'charmbracelet.glow'; Name = 'glow' },
    @{ Id = 'LLVM.LLVM'; Name = 'LLVM/clangd' },
    @{ Id = 'OpenJS.NodeJS.LTS'; Name = 'Node.js LTS' },
    @{ Id = 'DEVCOM.FiraCodeNerdFont'; Name = 'FiraCode Nerd Font' }
)

function Test-Installed {
    param([string]$Id)
    $out = & winget list --id $Id -e --accept-source-agreements 2>$null
    if ($LASTEXITCODE -ne 0) { return $false }
    return [bool]($out | Select-String -SimpleMatch $Id)
}

function Get-InstalledManifest {
    $installed = @()
    foreach ($entry in $Manifest) {
        if (Test-Installed $entry.Id) { $installed += $entry }
    }
    return $installed
}

function Resolve-Entry {
    param([string]$Name)
    $match = $Manifest | Where-Object {
        $_.Id -eq $Name -or $_.Name -eq $Name
    } | Select-Object -First 1
    if ($match) { return $match }
    return @{ Id = $Name; Name = $Name }
}

function Remove-Entries {
    param([array]$Entries)

    if ($Entries.Count -eq 0) {
        Write-Host 'Nothing to remove.'
        return
    }

    Write-Host "`nThe following packages will be removed:"
    foreach ($entry in $Entries) {
        Write-Host ("  - {0} ({1})" -f $entry.Name, $entry.Id)
    }

    if ($DryRun) {
        foreach ($entry in $Entries) {
            Write-Host ("Would run: winget uninstall --id {0} -e" -f $entry.Id)
        }
        return
    }

    foreach ($entry in $Entries) {
        Write-Host "`nRemoving $($entry.Name)..."
        & winget uninstall --id $entry.Id -e --accept-source-agreements
        if ($LASTEXITCODE -ne 0) {
            Write-Warning "winget could not remove $($entry.Id)."
        }
    }
}

if ($List) {
    $installed = Get-InstalledManifest
    if ($installed.Count -eq 0) {
        Write-Host "None of this repo's packages are installed."
    }
    else {
        Write-Host "Installed from this repo's package set:"
        $installed | ForEach-Object { Write-Host ("  - {0} ({1})" -f $_.Name, $_.Id) }
    }
    return
}

if ($All) {
    $installed = Get-InstalledManifest
    if ($installed.Count -eq 0) {
        Write-Host 'Nothing to remove.'
        return
    }
    Write-Host 'About to remove everything this repo tracks (Git and PowerShell excepted).'
    $installed | ForEach-Object { Write-Host ("  - {0}" -f $_.Name) }
    $reply = Read-Host "Type 'remove all' to confirm"
    if ($reply -ne 'remove all') {
        Write-Host 'Aborted.'
        return
    }
    Remove-Entries -Entries $installed
    return
}

if ($Package) {
    $entries = @()
    foreach ($name in $Package) {
        $entry = Resolve-Entry $name
        if (Test-Installed $entry.Id) {
            $entries += $entry
        }
        else {
            Write-Host "Skipping '$name': not installed."
        }
    }
    Remove-Entries -Entries $entries
    return
}

Write-Host 'Software removal (winget)'
Write-Host '  1) Remove specific packages by name'
Write-Host '  2) Remove every package this repo tracks'
Write-Host '  3) List what is installed'
Write-Host '  4) Quit'
$choice = Read-Host 'Choice [1-4]'

switch ($choice) {
    '1' {
        $answer = Read-Host 'Package name(s), comma separated'
        $names = $answer -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ }
        $entries = @()
        foreach ($name in $names) {
            $entry = Resolve-Entry $name
            if (Test-Installed $entry.Id) {
                $entries += $entry
            }
            else {
                Write-Host "Skipping '$name': not installed."
            }
        }
        if ($entries.Count -eq 0) { Write-Host 'No installed packages matched.'; return }
        $reply = Read-Host ("Remove {0} package(s)? [y/N]" -f $entries.Count)
        if ($reply -match '^(y|yes)$') { Remove-Entries -Entries $entries }
        else { Write-Host 'Aborted.' }
    }
    '2' {
        $installed = Get-InstalledManifest
        if ($installed.Count -eq 0) { Write-Host 'Nothing to remove.'; return }
        Write-Host 'About to remove everything this repo tracks (Git and PowerShell excepted).'
        $installed | ForEach-Object { Write-Host ("  - {0}" -f $_.Name) }
        $reply = Read-Host "Type 'remove all' to confirm"
        if ($reply -eq 'remove all') { Remove-Entries -Entries $installed }
        else { Write-Host 'Aborted.' }
    }
    '3' {
        $installed = Get-InstalledManifest
        if ($installed.Count -eq 0) { Write-Host "None of this repo's packages are installed." }
        else {
            Write-Host "Installed from this repo's package set:"
            $installed | ForEach-Object { Write-Host ("  - {0} ({1})" -f $_.Name, $_.Id) }
        }
    }
    default { Write-Host 'Nothing to do.' }
}
