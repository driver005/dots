#!/usr/bin/env bash
# Keep Centaur Emacs and its packages current. Idempotent, safe to re-run.
set -euo pipefail

EMACS_DIR="${EMACS_DIR:-$HOME/.emacs.d}"

if [ -d "$EMACS_DIR/.git" ]; then
    echo "==> Centaur core"
    git -C "$EMACS_DIR" pull --ff-only
fi

echo "==> Centaur packages"
emacs --batch --eval "(progn (require 'package) (package-refresh-contents) (package-upgrade-all t))"
