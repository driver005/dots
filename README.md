# DOTFILES

Add https://www.nerdfonts.com/ to terminal!!!

# Setup Nerd Fonts in Chrome OS terminal
## https://gist.github.com/izzqz/af36c5bbde67ffff0f7614cf738d75a5

Press `Ctr + Shift + j` to open devtools console in crostini terminal.

Paste this to use `Jetbrais Mono` with ligatures:
```js
term_.prefs_.set('font-family', 'JetBrains Mono Nerd Font, monospace');
term_.prefs_.set('user-css-text', '@font-face {font-family: "JetBrains Mono Nerd Font"; src: url("https://raw.githubusercontent.com/ryanoasis/nerd-fonts/master/patched-fonts/JetBrainsMono/Ligatures/Regular/JetBrainsMonoNerdFont-Regular.ttf"); font-weight: normal; font-style: normal;} x-row {text-rendering: optimizeLegibility;font-variant-ligatures: normal;}')
```

1. To change font, replace url path to raw .ttf file with your font in [Nerd Fonts repository](https://github.com/ryanoasis/nerd-fonts/tree/master)
2. To disable ligatures, delete `x-row` class in `user-css-text` parameter

# please check

``` bash
echo 'export PATH="/home/default/.npm-global/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

# Run

Linux (or WSL2):

```bash
./setup.sh
```

# Windows

Native Windows (Neovim, Helix, Doom Emacs, Nushell, Starship, Windows Terminal):

```powershell
git clone <this-repo> $HOME\dots
cd $HOME\dots
pwsh -ExecutionPolicy Bypass -File .\setup.ps1
# or, before PowerShell 7 is installed:
powershell -ExecutionPolicy Bypass -File .\setup.ps1
```

See `windows/README.md` for flags and the list of Linux-only pieces. For full parity (kitty, systemd services, hibernation), use WSL2 and run `./setup.sh` inside it.

# Removing software

Both installers ship a matching uninstaller. It asks first whether to remove
specific packages or everything this repo installed, prints the exact list, and
only proceeds after confirmation. Dotfiles and configs are left alone.

Linux:

```bash
./scripts/remove-software.sh              # prompt: specific / all / list
./scripts/remove-software.sh alacritty    # remove named packages
./scripts/remove-software.sh --all        # repo's optional package set
./scripts/remove-software.sh --list       # what is installed
./scripts/remove-software.sh --dry-run --all
```

Windows:

```powershell
pwsh -File .\windows\remove-software.ps1          # prompt
pwsh -File .\windows\remove-software.ps1 -Package Alacritty
pwsh -File .\windows\remove-software.ps1 -All
pwsh -File .\windows\remove-software.ps1 -List
pwsh -File .\windows\remove-software.ps1 -All -DryRun
```

`--all`/`-All` skips bootstrap tools (`git`, `curl`, `zsh`, `stow`,
`base-devel`/`build-essential`, Git for Windows, PowerShell) so the machine
stays usable. Emacs/Doom config and user dotfiles are never deleted.

# Power Management & Safe Hibernation

To configure safe NVIDIA hibernation, ZRAM offloading, and Btrfs sync hooks:
```bash
sudo ./hypernation/setup-hibernate.sh
```
See `hypernation/README.md` for full architectural details.
