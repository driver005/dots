# Dotfiles PowerShell profile.
# Linked to $PROFILE.CurrentUserAllHosts by windows/setup.ps1.

$Dotfiles = if ($env:DOTFILES) { $env:DOTFILES } else { Join-Path $HOME 'dots' }

# --- Environment -----------------------------------------------------------
$env:EDITOR = 'nvim'
$env:VISUAL = 'nvim'
$env:STARSHIP_CONFIG = Join-Path $HOME '.config\starship.toml'
$env:NOTES_DIR = Join-Path $HOME 'notes'
$env:PYTHONUTF8 = '1'
$env:DOOMDIR = Join-Path $env:APPDATA 'doom'
if (-not $env:EMACSDIR) { $env:EMACSDIR = Join-Path $HOME '.emacs.d' }
$env:FZF_DEFAULT_OPTS = '--height 60% --layout=reverse --border'

$localBin = Join-Path $HOME '.local\bin'
if (Test-Path -LiteralPath $localBin) {
    $env:Path = "$localBin;$env:Path"
}

# --- PSReadLine ------------------------------------------------------------
if (Get-Module -ListAvailable PSReadLine) {
    Import-Module PSReadLine -ErrorAction SilentlyContinue
    try {
        Set-PSReadLineOption -PredictionSource HistoryAndPlugin -ErrorAction Stop
        Set-PSReadLineOption -PredictionViewStyle ListView -ErrorAction Stop
    }
    catch {
        Set-PSReadLineOption -PredictionSource History -ErrorAction SilentlyContinue
    }
    Set-PSReadLineOption -HistorySearchCursorMovesToEnd -ErrorAction SilentlyContinue
    Set-PSReadLineOption -BellStyle None -ErrorAction SilentlyContinue
}

# --- Prompt and directory jumping -----------------------------------------
if (Get-Command starship -ErrorAction SilentlyContinue) {
    (& starship init powershell) | Out-String | Invoke-Expression
}

if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    (& zoxide init powershell) | Out-String | Invoke-Expression
}

# --- Small conveniences ----------------------------------------------------
Set-Alias -Name vim -Value nvim -Force -ErrorAction SilentlyContinue
Set-Alias -Name vi -Value nvim -Force -ErrorAction SilentlyContinue

function touch {
    param([Parameter(Mandatory)][string]$Path)
    if (Test-Path -LiteralPath $Path) {
        (Get-Item -LiteralPath $Path).LastWriteTime = Get-Date
    }
    else {
        New-Item -ItemType File -Path $Path -Force | Out-Null
    }
}

function ll {
    Get-ChildItem -Force @args
}

# Secrets/API keys, if present. Same idea as ~/.bashrc.secrets on Linux.
$secrets = Join-Path $HOME '.config\dotfiles\secrets.ps1'
if (Test-Path -LiteralPath $secrets) {
    . $secrets
}

# --- Doom Emacs ------------------------------------------------------------
$doomCore = Join-Path $HOME '.emacs.d'
if (Test-Path -LiteralPath $doomCore) {
    function doom { & (Join-Path $doomCore 'bin\doom.ps1') @args }
    function dm {
        $initDir = Join-Path $HOME '.emacs.d'
        $emacsCmd = Get-Command emacs.exe -ErrorAction SilentlyContinue
        $runemacs = if ($emacsCmd) {
            Join-Path (Split-Path -Parent $emacsCmd.Source) 'runemacs.exe'
        }
        if (-not $runemacs -or -not (Test-Path -LiteralPath $runemacs)) {
            $runemacs = 'runemacs.exe'
        }
        Start-Process $runemacs -ArgumentList (@('--init-directory', $initDir) + $args)
    }
}
