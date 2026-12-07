#!/usr/bin/env bash
# Install Doom Emacs with Evil on Wayland/PGTK. Idempotent: safe to re-run.
set -euo pipefail

DOTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> Emacs (Wayland/PGTK)"
if command -v emacs &>/dev/null && ! emacs --batch --eval '(princ system-configuration-features)' 2>/dev/null | grep -q 'PGTK'; then
  echo "  Found non-PGTK Emacs. Replacing with emacs-wayland..."
  sudo pacman -Rdd --noconfirm emacs || true
fi
sudo pacman -S --needed --noconfirm emacs-wayland

DOOM_DIR="$HOME/.emacs.doom.d"
DOOMDIR="$HOME/.config/doom"

echo "==> Doom Emacs (core)"
if [ ! -e "$DOOM_DIR" ]; then
  git clone --depth 1 https://github.com/doomemacs/doomemacs "$DOOM_DIR"
else
  git -C "$DOOM_DIR" pull --ff-only
fi

echo "==> config symlinks (~/.config/doom -> ../dots/emacs/doom)"
if [ -e "$HOME/.config/doom" ] && [ ! -L "$HOME/.config/doom" ]; then
  mv "$HOME/.config/doom" "$HOME/.config/doom.bak.$(date +%s)"
fi
ln -sfnv "$DOTS_DIR/emacs/doom" "$HOME/.config/doom"

echo "==> org data symlink (~/org -> ../dots/org, git-synced)"
if [ -e "$HOME/org" ] && [ ! -L "$HOME/org" ]; then
  mv "$HOME/org" "$HOME/org.bak.$(date +%s)"
fi
ln -sfnv "$DOTS_DIR/org" "$HOME/org"

echo "==> spell/grammar checkers requirements (aspell, LanguageTool)"
"$(dirname "${BASH_SOURCE[0]}")/install-requirements.sh"

echo "==> doom install (--force suppresses prompts, safe to re-run)"
DOOMDIR="$DOOMDIR" "$DOOM_DIR/bin/doom" install --force --env --install

echo "==> doom build (compile packages for speed)"
DOOMDIR="$DOOMDIR" "$DOOM_DIR/bin/doom" build || true

echo "==> AOT Native Compilation (wait for hardware acceleration to finish)"
emacs --batch -Q --eval "(when (fboundp 'native-compile-async)
  (require 'comp-run)
  (message \"Starting blocking AOT native compilation...\")
  (native-compile-async \"$DOOM_DIR/.local/straight/\" t)
  (while (or (and (boundp 'comp-async-compilations) (> (hash-table-count comp-async-compilations) 0))
             (and (boundp 'comp-files-queue) comp-files-queue))
    (message \"Files left to compile: %s\" (if (boundp 'comp-async-compilations)
                                               (hash-table-count comp-async-compilations)
                                             (length comp-files-queue)))
    (sleep-for 2)))"

echo "==> systemd user service (Wayland + Doom, no X11 fallback)"
install -Dm644 "$DOTS_DIR/emacs/emacs.service.d/10-doom.conf" \
  "$HOME/.config/systemd/user/emacs.service.d/10-doom.conf"
systemctl --user daemon-reload
systemctl --user enable emacs || true
systemctl --user reset-failed emacs || true
systemctl --user restart emacs || true

echo "==> shorthand aliases (doom, dm)"
ALIAS_MARKER="# emacs-install.sh: doom shorthands"
ALIAS_BLOCK="$ALIAS_MARKER
alias doom='DOOMDIR=\$HOME/.config/doom GTK_IM_MODULE=none GDK_BACKEND=wayland emacs --init-directory=\$HOME/.emacs.doom.d'
alias dm='emacsclient -c -a \"emacs\"'"
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
  if [ -e "$rc" ]; then
    # Drop the old Chemacs/Spacemacs alias block if it is still there.
    sed -i '/# emacs-install\.sh: doom\/spacemacs profile shorthands/,+2d' "$rc" 2>/dev/null || true
    if ! grep -qF "$ALIAS_MARKER" "$rc"; then
      printf '\n%s\n' "$ALIAS_BLOCK" >> "$rc"
    fi
  fi
done

echo
echo "==> Done."
echo "Doom starts with: emacs --init-directory ~/.emacs.doom.d"
echo "Daemon: systemctl --user status emacs"
echo "Open a frame: emacsclient -c"
