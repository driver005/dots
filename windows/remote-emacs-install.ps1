#Requires -Version 5.1
<#
.SYNOPSIS
    Create Windows launchers that run Emacs on a remote Linux host over SSH.

.DESCRIPTION
    No WSL, no Smart App Control change: the Windows binaries involved are the
    signed OpenSSH client and Windows Terminal. Emacs itself runs on the Linux
    machine.

    remacs.cmd      terminal Emacs over SSH (works in any terminal)
    remacs-gui.cmd  GUI Emacs with X11 forwarding (needs an X server, e.g.
                    MobaXterm or X410; VcXsrv is unsigned and may be blocked)

.PARAMETER HostName
    SSH target, e.g. user@192.168.1.20 or user@linux-box.

.EXAMPLE
    pwsh -ExecutionPolicy Bypass -File .\windows\remote-emacs-install.ps1 -HostName me@linux-box
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$HostName
)

$ErrorActionPreference = 'Stop'

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Add-ToUserPath {
    param([string]$Directory)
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

if (-not (Get-Command ssh.exe -ErrorAction SilentlyContinue)) {
    throw 'ssh.exe not found. Install the Windows OpenSSH client: Settings > Apps > Optional features > OpenSSH Client.'
}

Write-Step "Testing SSH connection to $HostName"
& ssh.exe -o BatchMode=yes -o ConnectTimeout=8 $HostName 'command -v emacs >/dev/null' 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Warning 'SSH login or remote emacs was not confirmed. Launchers are still created; fix SSH keys/host and retry.'
}

$ShimDir = Join-Path $HOME '.local\bin'
New-Item -ItemType Directory -Force -Path $ShimDir | Out-Null

$tui = @"
@echo off
ssh -t $HostName "emacs -nw %*"
"@
Set-Content -Path (Join-Path $ShimDir 'remacs.cmd') -Value $tui -Encoding ASCII

$gui = @"
@echo off
ssh -X $HostName "emacs %*"
"@
Set-Content -Path (Join-Path $ShimDir 'remacs-gui.cmd') -Value $gui -Encoding ASCII

Add-ToUserPath $ShimDir
[Environment]::SetEnvironmentVariable('REMACS_HOST', $HostName, 'User')

Write-Step 'Done'
Write-Host @'
Open a new terminal, then:

  remacs         terminal Emacs on the Linux host (no X server needed)
  remacs-gui     GUI Emacs via X11 forwarding

For remacs-gui you need a signed X server on Windows (MobaXterm, X410);
VcXsrv and other unsigned servers can be blocked by Smart App Control.

On the Linux host, make sure sshd runs and your key is authorized:

  systemctl --user status sshd    # or: sudo systemctl status ssh
  ssh-copy-id me@linux-box        # from Git Bash
'@ -ForegroundColor Green
