# Windows

Two supported paths:

1. **Native Windows** — Neovim, Helix, Nushell, Starship, Alacritty, Windows Terminal, fzf/rg/fd/zoxide.
2. **WSL2** — full Linux parity, including tmux, kitty, systemd services and the hibernation setup.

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

- installs core tools with `winget` (Git, PowerShell 7, Neovim, Nushell, Starship, ripgrep, fd, fzf, zoxide; optional Windows Terminal, Helix, Alacritty, LLVM/clangd, glow, FiraCode Nerd Font),
- links `nvim`, `helix`, `alacritty`, `starship` and the Nushell configs into the paths the Windows builds expect,
- links `windows/profile.ps1` to `$PROFILE.CurrentUserAllHosts`,
- adds a Catppuccin scheme plus `Nushell (dots)` and `PowerShell 7 (dots)` profiles to Windows Terminal,
- sets `DOTFILES`, `EDITOR`, `VISUAL`, `STARSHIP_CONFIG`, `NOTES_DIR`.

Links are junctions for directories and hardlinks for files, so edits in the repo are live. No admin rights or Developer Mode are needed. If linking fails (repo on another volume), the script copies instead.

Useful flags:

```powershell
.\windows\setup.ps1 -NoPackages      # only link configs
.\windows\setup.ps1 -SkipTerminal   # leave Windows Terminal alone
.\windows\setup.ps1 -CopyConfigs    # copy instead of link
.\windows\setup.ps1 -SyncPlugins    # headless LazyVim sync
```

### Install the font manually

If winget does not have the Nerd Font package:

<https://www.nerdfonts.com/font-downloads> → FiraCode Nerd Font → install → select it in Windows Terminal / Alacritty.

### What works natively

- Neovim/LazyVim, Helix, Nushell, Starship, Alacritty, Windows Terminal.
- fzf, ripgrep, fd, zoxide, git.
- The AI plugins that are installed on PATH (CodeCompanion, MCPHub). Tabby is skipped because its service manager is systemd.

### What is Linux-only

- `tmux` (use Windows Terminal panes, or WSL2 + tmux).
- `kitty` (not available on Windows; use Windows Terminal or Alacritty).
- systemd services: Tabby, OmniRoute, octocode.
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

Then add a WSL profile in Windows Terminal (Settings → Add a new profile → Ubuntu). The native setup still gives you the same Neovim/Helix/Nushell configs on the Windows side; WSL gives the Linux-only services.

## Line endings

`.gitattributes` keeps shell scripts, Lua, Nushell, TOML and JSON as LF, and `.ps1` as CRLF, so the same checkout works in both places.
