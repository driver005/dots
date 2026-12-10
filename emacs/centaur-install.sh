#!/usr/bin/env bash
# Install Centaur Emacs with this repo's config. Idempotent: safe to re-run.
set -euo pipefail

DOTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EMACS_DIR="${EMACS_DIR:-$HOME/.emacs.d}"

if ! command -v emacs >/dev/null 2>&1; then
    echo "==> Installing Emacs"
    if command -v pacman >/dev/null 2>&1; then
        sudo pacman -S --needed --noconfirm emacs-wayland
    elif command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update
        sudo apt-get install -y emacs
    else
        echo "No supported package manager found; install Emacs manually." >&2
        exit 1
    fi
fi

echo "==> Centaur Emacs core ($EMACS_DIR)"
if [ -d "$EMACS_DIR/.git" ]; then
    git -C "$EMACS_DIR" pull --ff-only
else
    if [ -e "$EMACS_DIR" ]; then
        mv "$EMACS_DIR" "$EMACS_DIR.bak.$(date +%s)"
    fi
    git clone --depth 1 https://github.com/seagle0128/.emacs.d.git "$EMACS_DIR"
fi

# package-vc expects this directory to exist when building packages.
mkdir -p "$EMACS_DIR/site-lisp"

echo "==> Linking this repo's config"
ln -sfn "$DOTS_DIR/emacs/centaur" "$EMACS_DIR/centaur"
ln -sfn "$EMACS_DIR/centaur/custom.el" "$EMACS_DIR/custom.el"
ln -sfn "$EMACS_DIR/centaur/custom-post.el" "$EMACS_DIR/custom-post.el"

echo "==> First init (installs packages; may take minutes)"
# Batch init still runs init.el, so use-package :ensure installs everything.
emacs --batch --eval '(princ "centaur init ok\n")'

echo "==> systemd user service (Wayland, standard ~/.emacs.d)"
if command -v systemctl >/dev/null 2>&1; then
    rm -f "$HOME/.config/systemd/user/emacs.service.d/10-doom.conf"
    install -Dm644 "$DOTS_DIR/emacs/emacs.service.d/10-centaur.conf" \
        "$HOME/.config/systemd/user/emacs.service.d/10-centaur.conf"
    systemctl --user daemon-reload || true
    systemctl --user enable emacs || true
    systemctl --user restart emacs || true
fi

echo "==> nerd-icons fonts"
emacs --batch --eval "(progn (require 'nerd-icons nil t) (when (fboundp 'nerd-icons-install-fonts) (nerd-icons-install-fonts t)))" || \
    echo "Font install failed; run M-x nerd-icons-install-fonts inside Emacs."

echo "==> shell shortcuts (ec, et, ee, em)"
ALIAS_MARKER="# centaur-install.sh: emacs shortcuts"
ALIAS_BLOCK="$ALIAS_MARKER
alias em='emacs'
alias ec='emacsclient -c'
alias et='emacsclient -t'
alias ee='emacsclient -e'"
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    if [ -e "$rc" ] && ! grep -qF "$ALIAS_MARKER" "$rc"; then
        printf '\n%s\n' "$ALIAS_BLOCK" >> "$rc"
    fi
done

echo
echo "Centaur installed in $EMACS_DIR."
echo "Start Emacs with: emacs  (or ec for a client frame)"
