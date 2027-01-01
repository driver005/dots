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

INSTALL_EMACS=false
ask_yes_no "Install Centaur Emacs (Wayland-only)?" && INSTALL_EMACS=true
INSTALL_TABBY=false
ask_yes_no "Install Tabby (self-hosted AI completion + repo index, Doom-only)?" && INSTALL_TABBY=true
INSTALL_STRIX=false
ask_yes_no "Install Strix (autonomous AI penetration testing tool)?" && INSTALL_STRIX=true
INSTALL_OPENCODE=false
ask_yes_no "Install OpenCode (AI coding agent CLI)?" && INSTALL_OPENCODE=true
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

# Vim: symlink our config to ~/.vimrc (Vim reads ~/.vimrc; repo keeps vim/vimrc).
ln -sfnv "$PWD/vim/vimrc" "$HOME/.vimrc"


if [ "$INSTALL_2K_TOOLS" = true ]; then
    # Install 2kabhishek CLI tools (tdo, mkrepo, ghpm, git-sync, cmtr, gitrim)
    # + set up NOTES_DIR and the git-sync repo-list config.
    ./scripts/install-2k-cli-tools.sh
fi

if [ "$INSTALL_TABBY" = true ]; then
    # Install Tabby (self-hosted AI completion + repo index) as a systemd --user
    # service (see tabby/tabby-install.sh for details).
    ./tabby/tabby-install.sh
fi

if [ "$INSTALL_STRIX" = true ]; then
    # Install Strix (autonomous AI penetration testing tool)
    ./scripts/strix-install.sh
fi

if [ "$INSTALL_OPENCODE" = true ]; then
    # Install OpenCode v2 and symlink it into ~/.local/bin
    ./scripts/opencode-install.sh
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
    # Pacman hook: auto-update LazyVim/Doom plugins after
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


if [ "$INSTALL_EMACS" = true ]; then
    # Install Emacs (Wayland/PGTK) + Centaur with this repo's config.
    ./emacs/centaur-install.sh
fi

source ~/.bashrc
