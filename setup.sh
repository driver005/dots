#!/usr/bin/env bash
# This script targets Linux and WSL. Native Windows uses setup.ps1.
case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*)
        echo "Native Windows detected. Run: pwsh -ExecutionPolicy Bypass -File ./setup.ps1"
        exit 1
        ;;
esac

# Auto-detect architecture if not provided
if [ -z "$1" ]; then
    ARCH=$(uname -m)
    echo "No architecture provided. Auto-detected: $ARCH"
else
    ARCH="$1"
fi

echo "Building for architecture: $ARCH"

# function to check if a command exists
command_exists() {
    command -v "$1" &>/dev/null
}

ask_yes_no() {
    local prompt="$1"
    local reply
    read -r -p "$prompt [Y/n] " reply
    [[ -z "$reply" || "$reply" =~ ^[Yy]$ ]]
}

INSTALL_TMUX=false
ask_yes_no "Install tmux (multiplexer + full plugin ecosystem)?" && INSTALL_TMUX=true
INSTALL_HELIX=false
ask_yes_no "Install Helix editor?" && INSTALL_HELIX=true
INSTALL_LEM=false
ask_yes_no "Install Lem editor (build from source, vi-mode, Emacs keybindings disabled)?" && INSTALL_LEM=true
INSTALL_EMACS=false
ask_yes_no "Install Emacs (Chemacs2 + Doom Emacs + Spacemacs)?" && INSTALL_EMACS=true
INSTALL_TABBY=false
ask_yes_no "Install Tabby (self-hosted AI completion + repo index, Doom-only)?" && INSTALL_TABBY=true
INSTALL_OCTOCODE=false
ask_yes_no "Install octocode (codebase graph MCP server, Doom-only)?" && INSTALL_OCTOCODE=true
INSTALL_OMNIROUTE=false
ask_yes_no "Install OmniRoute (universal AI gateway on localhost:20128)?" && INSTALL_OMNIROUTE=true
INSTALL_STRIX=false
ask_yes_no "Install Strix (autonomous AI penetration testing tool)?" && INSTALL_STRIX=true
INSTALL_SKILLS=false
ask_yes_no "Install global agent skills (Caveman, Superpowers, book-to-skill, ADHD, no-ai-slop)?" && INSTALL_SKILLS=true
INSTALL_2K_TOOLS=false
ask_yes_no "Install 2kabhishek CLI tools (tdo, mkrepo, ghpm, git-sync, cmtr, gitrim)?" && INSTALL_2K_TOOLS=true
INSTALL_UPDATE_HOOK=false
ask_yes_no "Install the pacman hook that auto-updates these tools on every garuda-update?" && INSTALL_UPDATE_HOOK=true
INSTALL_HIBERNATE=false
ask_yes_no "Configure NVIDIA power management & safe hibernation?" && INSTALL_HIBERNATE=true

# Detect package manager and set install command
if command_exists pacman; then
    echo "Detected pacman package manager."
    PKG_INSTALL="sudo pacman -S --noconfirm"
    PKG_UPDATE="sudo pacman -Sy"
elif command_exists apt; then
    echo "Detected apt package manager."
    PKG_INSTALL="sudo apt install -y"
    PKG_UPDATE="sudo apt update"
else
    echo "Error: No supported package manager found (apt or pacman)."
    exit 1
fi

# Update package lists
$PKG_UPDATE

# Install git and curl (if not installed)
if ! command_exists git; then
    echo "git not found. installing git..."
    $PKG_INSTALL git
fi
if ! command_exists curl; then
    echo "curl not found. installing curl..."
    $PKG_INSTALL curl
fi
if ! command_exists zsh; then
    echo "zsh not found. installing zsh..."
    $PKG_INSTALL zsh
fi

# Install fzf if not installed
if ! command_exists fzf; then
    echo "Fzf not found. Installing fzf..."
    if command_exists pacman; then
        $PKG_INSTALL fzf
    else
        git clone --depth 1 https://github.com/junegunn/fzf.git ~/.fzf
        sudo ~/.fzf/install
    fi
fi

# Install starship if not installed
if ! command_exists starship; then
    echo "Starship not found. Installing starship..."
    curl -sS https://starship.rs/install.sh | sudo sh
    echo 'eval "$(starship init bash)"' >> ~/.bashrc
fi

# Install zoxide if not installed
if ! command_exists zoxide; then
    echo "zoxide not found. installing zoxide..."
    if command_exists pacman; then
        $PKG_INSTALL zoxide
    else
        curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sudo sh
    fi
fi

if [ "$INSTALL_TMUX" = true ]; then
    # Install tmux if not installed
    if ! command_exists tmux; then
        echo "Tmux not found. Installing tmux..."
        $PKG_INSTALL tmux
    fi

    # Install clipboard tool for tmux-yank
    if ! command_exists wl-copy && ! command_exists xsel && ! command_exists xclip; then
        echo "Installing wl-clipboard for tmux-yank..."
        $PKG_INSTALL wl-clipboard
    fi
fi

# Install stow if not installed
if ! command_exists stow; then
    echo "Stow not found. Installing stow..."
    $PKG_INSTALL stow
fi

# Install ripgrep if not installed
if ! command_exists rg; then
    echo "Ripgrep not found. Installing ripgrep..."
    $PKG_INSTALL ripgrep
fi

if [ "$INSTALL_TMUX" = true ]; then
    # Install sysstat for tmux-cpu accurate readings
    if ! command_exists iostat; then
        echo "sysstat not found. Installing sysstat..."
        $PKG_INSTALL sysstat
    fi

    # Install tmux plugin dependencies
    if ! command_exists ruby; then
        echo "ruby not found. Installing ruby (required by tmux-jump)..."
        $PKG_INSTALL ruby
    fi

    # proxychains-ng + tor: for the tor.conf tmux variant (proxychains-wrapped
    # shells route traffic through Tor).
    if ! command_exists proxychains && ! command_exists proxychains4; then
        echo "proxychains not found. Installing (required by tor.conf variant)..."
        if command_exists pacman; then
            $PKG_INSTALL proxychains-ng
        else
            $PKG_INSTALL proxychains4
        fi
    fi
    if ! command_exists tor; then
        echo "tor not found. Installing (required by tor.conf variant)..."
        $PKG_INSTALL tor
    fi

    # libtmux: Python dep for tmux-window-name (smart window naming). Without
    # it the plugin silently no-ops and windows fall back to "bash".
    if ! python3 -c "import libtmux" 2>/dev/null; then
        echo "libtmux not found. Installing (required by tmux-window-name)..."
        if command_exists pacman; then
            $PKG_INSTALL python-libtmux
        else
            python3 -m pip install --user libtmux 2>/dev/null || \
                python3 -m pip install --user --break-system-packages libtmux
        fi
    fi

    if ! command_exists cargo; then
        echo "cargo not found. Installing cargo (required by tmux-thumbs)..."
        if command_exists pacman; then
            $PKG_INSTALL rust
        else
            $PKG_INSTALL cargo
        fi
    fi

    if ! command_exists fpp; then
        echo "fpp not found. Installing pathpicker (required by tmux-fpp)..."
        if command_exists pacman; then
            python3 -m pip install --user pathpicker 2>/dev/null || echo "Skipping pathpicker on pacman (install from AUR if needed)."
        else
            $PKG_INSTALL pathpicker || python3 -m pip install --user pathpicker
        fi
    fi

    if ! command_exists urlview; then
        echo "urlview not found. Installing urlview (required by tmux-urlview)..."
        $PKG_INSTALL urlview 2>/dev/null || echo "Skipping urlview (install manually if needed)."
    fi

    if ! command_exists playerctl; then
        echo "playerctl not found. Installing playerctl (required by tmux-now-playing)..."
        $PKG_INSTALL playerctl 2>/dev/null || echo "Skipping playerctl (now-playing will be disabled)."
    fi

    if ! command_exists fdfind && ! command_exists fd; then
        echo "fd not found. Installing fd (required by tmux-fzf-open-files-nvim)..."
        if command_exists pacman; then
            $PKG_INSTALL fd
        else
            $PKG_INSTALL fd-find
        fi
    fi

    if ! command_exists notify-send; then
        echo "notify-send not found. Installing libnotify (required by tmux-notify)..."
        if command_exists pacman; then
            $PKG_INSTALL libnotify
        else
            $PKG_INSTALL libnotify-bin
        fi
    fi
fi

# Install clangd if not installed
if ! command_exists clangd; then
    echo "clangd not found. Installing clangd..."
    $PKG_INSTALL clangd
fi

# Install luarocks if not installed
if ! command_exists luarocks; then
    echo "luarocks not found. Installing luarocks..."
    $PKG_INSTALL luarocks
fi

# Install glow if not installed (nvim/lua/plugins/markdown-preview-split.lua's <leader>cP)
if ! command_exists glow; then
    echo "glow not found. Installing glow..."
    $PKG_INSTALL glow
fi

# Install ast-grep if not installed
if ! command_exists sg; then
    echo "ast-grep not found. Installing ast-grep..."
    if command_exists pacman; then
        $PKG_INSTALL ast-grep
    else
        wget -qO ast-grep.zip https://github.com/ast-grep/ast-grep/releases/latest/download/app-x86_64-unknown-linux-gnu.zip
        sudo unzip -q ast-grep.zip -d /usr/local/bin sg
        rm -rf ast-grep.zip
    fi
fi

# Install nvim if not installed
if ! command_exists nvim; then
    echo "Nvim not found. Installing nvim..."
    ./nvim/install_nvim.sh ${ARCH}
fi

# For c++
if command_exists pacman; then
    $PKG_INSTALL base-devel
else
    $PKG_INSTALL build-essential
fi

stow --no-folding .

# Starship prompt: symlink our config to where starship reads it
# (~/.config/starship.toml is a plain file, not a stow-managed dir).
ln -sfnv "$PWD/starship/starship.toml" "$HOME/.config/starship.toml"

if [ "$INSTALL_TMUX" = true ]; then
    # Install / update tmux config (oh-my-tmux + plugins)
    ./scripts/tmux-install.sh
    tmux new-session -d -s rtb123
    tmux send-keys "tmux source ~/.config/tmux/tmux.conf" C-m
    tmux kill-session -t rtb123
fi

if [ "$INSTALL_2K_TOOLS" = true ]; then
    # Install 2kabhishek CLI tools (tdo, mkrepo, ghpm, git-sync, cmtr, gitrim)
    # + set up NOTES_DIR and the git-sync repo-list config.
    ./scripts/install-2k-cli-tools.sh
fi

if [ "$INSTALL_HELIX" = true ]; then
    # Install Helix + all language servers/formatters, symlink ~/.config/helix,
    # fetch treesitter grammars. (Config lives in dots/helix, symlinked like nvim.)
    ln -sfnv "$PWD/helix" "$HOME/.config/helix"
    ./scripts/helix-install.sh
fi

if [ "$INSTALL_LEM" = true ]; then
    # Build Lem (sbcl + qlot), symlink ~/.lem -> dots/lem (init.lisp: vi-mode).
    ./lem/scripts/install.sh
fi

if [ "$INSTALL_TABBY" = true ]; then
    # Install Tabby (self-hosted AI completion + repo index) as a systemd --user
    # service (see tabby/tabby-install.sh for details).
    ./tabby/tabby-install.sh
fi

if [ "$INSTALL_OCTOCODE" = true ]; then
    # Install octocode (codebase graph + semantic search MCP server, used via
    # SPC o g in Doom) and symlink its config (see octocode/octocode-install.sh).
    ./octocode/octocode-install.sh
fi

if [ "$INSTALL_OMNIROUTE" = true ]; then
    # Install & autoconfigure OmniRoute (universal AI gateway on localhost:20128)
    ./omniroute/omniroute-install.sh
    ./omniroute/setup-omniroute.sh
fi

if [ "$INSTALL_STRIX" = true ]; then
    # Install Strix (autonomous AI penetration testing tool)
    ./scripts/strix-install.sh
fi

if [ "$INSTALL_SKILLS" = true ]; then
    # Install and synchronize global agent skills
    ./skills/install-skills.sh
    # Register the default-agent-rules Claude Code plugin so i-have-adhd +
    # no-ai-slop (installed just above) actually auto-load every session
    # instead of sitting unused - see agents/claude/claude-install.sh.
    ./agents/claude/claude-install.sh
    # Same fix for agy/gemini-cli: caveman/superpowers/i-have-adhd/no-ai-slop
    # are present there too but don't auto-load on their own - see
    # agents/gemini/gemini-install.sh.
    ./agents/gemini/gemini-install.sh
fi



if [ "$INSTALL_UPDATE_HOOK" = true ]; then
    # Pacman hook: auto-update LazyVim/Helix/tmux/Doom/Spacemacs plugins after
    # every garuda-update (or manual pacman -Syu) via scripts/dotfiles-update.sh.
    sudo install -Dm644 "$PWD/scripts/dotfiles-update.hook" /etc/pacman.d/hooks/50-dotfiles-update.hook
fi

if [ "$INSTALL_HIBERNATE" = true ]; then
    # Configure NVIDIA power management, ZRAM swap offloading, and Btrfs sync hooks
    sudo ./hypernation/setup-hibernate.sh
fi

# Vimium (browser extension): can't be auto-installed - install it from the
# Chrome/Firefox store manually, then import dots/vimium/vimium.json via its
# options page (Import/Export Options). See dots/vimium/README.md.
echo "Vimium: install the extension manually, then import dots/vimium/vimium.json (see dots/vimium/README.md)."

# Download Universal AI URL Prompt for Chrome
if [ ! -d "$PWD/extensions/universal-ai-url-prompt" ]; then
    echo "Downloading Universal AI URL Prompt extension..."
    mkdir -p "$PWD/extensions"
    git clone https://github.com/penwyp/universal-ai-url-prompt "$PWD/extensions/universal-ai-url-prompt"
fi
echo "Universal AI URL Prompt downloaded to ~/dots/extensions/universal-ai-url-prompt."
echo "To install: Open Chrome -> go to chrome://extensions/ -> enable 'Developer mode' -> click 'Load unpacked' -> select the ~/dots/extensions/universal-ai-url-prompt folder."

# Source zshrc if it exists
if [ -f "$HOME/.config/zshrc/.zshrc" ]; then
    zsh -c "source ~/.config/zshrc/.zshrc"
else
    echo "Warning: ~/.config/zshrc/.zshrc not found, skipping..."
fi

if [ "$INSTALL_TMUX" = true ]; then
    # Kill any running tmux server so the next launch starts fresh - picks up
    # NOTES_DIR (for the tdo status segment) and any other new env/plugins.
    # NOTE: this closes all current tmux sessions.
    echo "Killing tmux server so a fresh one picks up NOTES_DIR + new plugins..."
    tmux kill-server 2>/dev/null || true
fi

if [ "$INSTALL_EMACS" = true ]; then
    # Install Emacs + Chemacs2, registering Doom Emacs and Spacemacs as
    # switchable profiles (see emacs/emacs-install.sh for details).
    ./emacs/emacs-install.sh
fi

source ~/.bashrc
