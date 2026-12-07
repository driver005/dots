#!/usr/bin/env bash
# Keep Doom Emacs current. Idempotent, safe to re-run.
# Wired into a pacman hook so it fires automatically on garuda-update (and any
# manual pacman -Syu).
set -euo pipefail

DOOM_DIR="$HOME/.emacs.doom.d"

if [ -e "$DOOM_DIR/bin/doom" ]; then
  echo "==> Doom Emacs (core + packages)"
  DOOMDIR="$HOME/.config/doom" "$DOOM_DIR/bin/doom" upgrade --force
fi
