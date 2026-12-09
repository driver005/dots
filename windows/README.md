# Windows

Two supported paths:

1. **Native Windows** — Neovim, Emacs/Doom, Nushell, Starship, Windows Terminal, fzf/rg/fd/zoxide.
2. **WSL2** — full Linux parity, including kitty, systemd services and the hibernation setup.

## Native Windows

Prerequisites: Windows 10/11 with `winget` (App Installer), and PowerShell 7 if you want the same profile PowerShell uses everywhere.

```powershell
git clone <this-repo> $HOME\dots
cd $HOME\dots
pwsh -ExecutionPolicy Bypass -File .\setup.ps1
# or, before PowerShell 7 is installed:
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

`setup.ps1` at the repo root is a thin wrapper around `windows/setup.ps1`.

The script:

- installs core tools with `winget` (Git, PowerShell 7, Neovim, Emacs, Nushell, Starship, ripgrep, fd, fzf, zoxide; optional Windows Terminal, LLVM/clangd, glow, JetBrainsMono Nerd Font),
- moves a conflicting `~\.emacs.d`/`~\.config\emacs` aside to a timestamped backup (Emacs prefers it over `--init-directory`),
- links `nvim`, `starship`, the Nushell configs and the Doom config (`%APPDATA%\doom`) into the paths the Windows builds expect,
- adds Neovim, Emacs and `~\.emacs.d\bin` (Doom CLI) to the user PATH, so `nvim`, `emacs`, `runemacs` and `doom` work in new terminals,
- installs Doom core into the standard `~\.emacs.d` (migrating an old `~\.emacs.doom.d`), so plain `emacs` loads Doom without `--init-directory`,
- writes `doom.cmd`/`dm.cmd` shims into `~\.local\bin` (PowerShell does not resolve bare names to `.ps1`; `dm` starts `runemacs.exe` directly, no daemon) and runs `doom sync` (`-SkipEmacs` opts out),
- adds Defender exclusions for `nvim.exe` and `emacs.exe` (paths + processes) and unblocks both binaries; needs an admin shell (`-SkipDefenderExclusions` opts out),
- links `windows/profile.ps1` to `$PROFILE.CurrentUserAllHosts`,
- adds a Catppuccin scheme plus `Nushell (dots)` and `PowerShell 7 (dots)` profiles to Windows Terminal,
- sets `DOTFILES`, `EDITOR`, `VISUAL`, `STARSHIP_CONFIG`, `NOTES_DIR`, `EMACSDIR`, `DOOMDIR`.

Links are junctions for directories and hardlinks for files, so edits in the repo are live. No admin rights or Developer Mode are needed. If linking fails (repo on another volume), the script copies instead.

Useful flags:

```powershell
.\windows\setup.ps1 -NoPackages      # only link configs
.\windows\setup.ps1 -SkipTerminal   # leave Windows Terminal alone
.\windows\setup.ps1 -CopyConfigs    # copy instead of link
.\windows\setup.ps1 -SyncPlugins    # headless LazyVim sync
.\windows\setup.ps1 -SkipEmacs      # skip Emacs/Doom install
.\windows\setup.ps1 -SkipDefenderExclusions  # leave Defender alone
```

Removing software again (prompts first, `-All` removes this repo's packages):

```powershell
.\windows\remove-software.ps1
.\windows\remove-software.ps1 -Package Alacritty
.\windows\remove-software.ps1 -All -DryRun
```

### Smart App Control blocks Emacs

If `runemacs.exe` is terminated and Windows Security shows “Ein Teil dieser App
wurde blockiert”, Smart App Control is blocking the unsigned GNU Emacs build.
Defender exclusions, `Unblock-File`, and this repo cannot bypass it.

- Off via UI: Windows Security → App & browser control → Smart App Control → Off.
  On Windows 11 builds with the April 2026 update or later, this can be turned
  back on without a reset; older builds required a reset.
- Off via installer (admin; runs `CiTool.exe -r` so it applies immediately):

```powershell
pwsh -ExecutionPolicy Bypass -File .\windows\setup.ps1 -DisableSmartAppControl
```

- Check the state:

```powershell
Get-MpComputerStatus | Select-Object SmartAppControlState, SmartAppControlExpiration
```

There is no per-app allow list. `Unblock-File` only helps downloaded script
files, not `.exe` binaries.
- Managed PC: ask IT for an AppLocker/WDAC exception.
- Alternative: run Emacs on a remote Linux host over SSH (no WSL, no SAC change):

```powershell
pwsh -ExecutionPolicy Bypass -File .\windows\remote-emacs-install.ps1 -HostName me@linux-box
# then, in a new terminal:
remacs        # terminal Emacs
remacs-gui    # GUI Emacs via X11 forwarding (signed X server required)
```

Only signed Windows binaries are involved (OpenSSH client, Windows Terminal),
so Smart App Control does not block anything. Emacs runs on the Linux machine.
For `remacs-gui`, use a signed X server such as MobaXterm or X410; VcXsrv is
unsigned and may itself be blocked.

### Install the font manually

If winget does not have the Nerd Font package:

<https://www.nerdfonts.com/font-downloads> → JetBrainsMono Nerd Font → install → select it in Windows Terminal.
Doom on Windows uses `JetBrainsMono Nerd Font` for code and icons; the installer installs it via winget (`DEVCOM.JetBrainsMonoNerdFont`).

### What works natively

- Neovim/LazyVim, Doom Emacs, Nushell, Starship, Windows Terminal.
- fzf, ripgrep, fd, zoxide, git.
- The AI plugins that are installed on PATH (CodeCompanion, MCPHub). Tabby is skipped because its service manager is systemd.

### What is Linux-only

- `kitty` (not available on Windows; use Windows Terminal).
- systemd services: Tabby.
- `hypernation/` (NVIDIA/ZRAM/Btrfs hibernation).
- pacman update hook.

For those, use WSL2.

## WSL2

```powershell
wsl --install -d Ubuntu
```

Inside WSL:

```bash
git clone <this-repo> ~/dots
cd ~/dots
./setup.sh
```

Then add a WSL profile in Windows Terminal (Settings → Add a new profile → Ubuntu). The native setup still gives you the same Neovim/Nushell configs on the Windows side; WSL gives the Linux-only services.

## Line endings

`.gitattributes` keeps shell scripts, Lua, Nushell, TOML and JSON as LF, and `.ps1` as CRLF, so the same checkout works in both places.
