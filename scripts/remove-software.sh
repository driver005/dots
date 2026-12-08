#!/usr/bin/env bash
set -euo pipefail

# Remove software installed by this dotfiles repo, either specific packages or
# the whole optional set. Config files and dotfiles are never touched.
#
# Usage:
#   ./scripts/remove-software.sh                 # interactive prompt
#   ./scripts/remove-software.sh alacritty       # remove named packages
#   ./scripts/remove-software.sh --all           # remove the repo's package set
#   ./scripts/remove-software.sh --list          # show what is installed
#   ./scripts/remove-software.sh --dry-run ...   # print commands only
#
# Bootstrap tools (git, curl, zsh, stow, base-devel/build-essential) are
# deliberately excluded from --all: removing them breaks the system.

DRY_RUN=false
MODE=""
REQUESTED=()

for arg in "$@"; do
    case "$arg" in
        --all) MODE="all" ;;
        --list) MODE="list" ;;
        --dry-run|-n) DRY_RUN=true ;;
        -h|--help)
            sed -n '2,16p' "$0" | sed 's/^# \{0,1\}//'
            exit 0
            ;;
        -*)
            echo "Unknown option: $arg" >&2
            exit 2
            ;;
        *)
            MODE="specific"
            REQUESTED+=("$arg")
            ;;
    esac
done

if command -v pacman >/dev/null 2>&1; then
    PM="pacman"
    MANIFEST=(
        alacritty kitty neovim emacs emacs-wayland
        fzf starship zoxide ripgrep clangd luarocks glow ast-grep
    )
elif command -v apt-get >/dev/null 2>&1; then
    PM="apt"
    MANIFEST=(
        alacritty kitty neovim emacs
        fzf starship zoxide ripgrep clangd luarocks glow
    )
else
    echo "No supported package manager found (pacman or apt)." >&2
    exit 1
fi

is_installed() {
    local pkg="$1"
    if [ "$PM" = "pacman" ]; then
        pacman -Qq "$pkg" >/dev/null 2>&1
    else
        dpkg -s "$pkg" >/dev/null 2>&1
    fi
}

# apt calls fd "fd-find"; accept the Arch name too.
normalize_name() {
    local pkg="$1"
    if [ "$PM" = "apt" ] && [ "$pkg" = "fd" ]; then
        echo "fd-find"
    else
        echo "$pkg"
    fi
}

installed_manifest() {
    local pkg
    for pkg in "${MANIFEST[@]}"; do
        is_installed "$pkg" && echo "$pkg"
    done
}

show_installed() {
    local found
    found="$(installed_manifest)"
    if [ -z "$found" ]; then
        echo "None of this repo's packages are installed."
    else
        echo "Installed from this repo's package set:"
        printf '  - %s\n' $found
    fi
}

remove_targets() {
    local targets=("$@")
    if [ "${#targets[@]}" -eq 0 ]; then
        echo "Nothing to remove."
        return
    fi

    echo
    echo "The following packages will be removed:"
    printf '  - %s\n' "${targets[@]}"
    echo

    if [ "$DRY_RUN" = true ]; then
        if [ "$PM" = "pacman" ]; then
            echo "Would run: sudo pacman -Rns ${targets[*]}"
        else
            echo "Would run: sudo apt-get remove --purge ${targets[*]}"
        fi
        return
    fi

    if [ "$PM" = "pacman" ]; then
        sudo pacman -Rns --noconfirm "${targets[@]}"
    else
        sudo apt-get remove --purge -y "${targets[@]}"
        sudo apt-get autoremove -y
    fi
}

pick_specific() {
    local -a names targets
    read -r -p "Package name(s), space separated: " -a names
    for name in "${names[@]}"; do
        name="$(normalize_name "$name")"
        if is_installed "$name"; then
            targets+=("$name")
        else
            echo "Skipping '$name': not installed."
        fi
    done
    if [ "${#targets[@]}" -eq 0 ]; then
        echo "No installed packages matched."
        return
    fi
    read -r -p "Remove ${#targets[@]} package(s)? [y/N] " reply
    case "$reply" in
        [yY]*) remove_targets "${targets[@]}" ;;
        *) echo "Aborted." ;;
    esac
}

pick_all() {
    local -a targets
    mapfile -t targets < <(installed_manifest)
    if [ "${#targets[@]}" -eq 0 ]; then
        echo "Nothing to remove."
        return
    fi
    echo "About to remove everything this repo installs (bootstrap tools excepted)."
    printf '  - %s\n' "${targets[@]}"
    read -r -p "Type 'remove all' to confirm: " reply
    if [ "$reply" = "remove all" ]; then
        remove_targets "${targets[@]}"
    else
        echo "Aborted."
    fi
}

case "$MODE" in
    list)
        show_installed
        ;;
    all)
        pick_all
        ;;
    specific)
        targets=()
        for name in "${REQUESTED[@]}"; do
            name="$(normalize_name "$name")"
            if is_installed "$name"; then
                targets+=("$name")
            else
                echo "Skipping '$name': not installed."
            fi
        done
        remove_targets "${targets[@]}"
        ;;
    "")
        echo "Software removal ($PM)"
        echo "  1) Remove specific packages by name"
        echo "  2) Remove every package this repo installs"
        echo "  3) List what is installed"
        echo "  4) Quit"
        read -r -p "Choice [1-4]: " choice
        case "$choice" in
            1) pick_specific ;;
            2) pick_all ;;
            3) show_installed ;;
            *) echo "Nothing to do." ;;
        esac
        ;;
esac
