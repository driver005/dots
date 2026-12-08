#!/usr/bin/env bash
set -euo pipefail

# Install OpenCode v2 with the official installer, then expose the binary on
# PATH through ~/.local/bin (the dotfiles already put that first in PATH).
# The installer manages ~/.opencode/bin; we only create a symlink.
#
# The official v1 installer lives at https://opencode.ai/install and prints a
# warning pointing at this v2 URL, so use v2 explicitly.

INSTALL_DIR="$HOME/.opencode/bin"
BIN_DIR="$HOME/.local/bin"
INSTALLER_URL="https://opencode.ai/v2/install"

if ! command -v curl >/dev/null 2>&1; then
    echo "curl is required to install OpenCode." >&2
    exit 1
fi

echo "Installing OpenCode v2..."
# --no-modify-path: this repo manages PATH through ~/.local/bin, so leave
# shell rc files alone.
curl -fsSL "$INSTALLER_URL" | bash -s -- --no-modify-path

if [ ! -x "$INSTALL_DIR/opencode" ]; then
    echo "OpenCode binary not found at $INSTALL_DIR/opencode after install." >&2
    exit 1
fi

mkdir -p "$BIN_DIR"
ln -sfn "$INSTALL_DIR/opencode" "$BIN_DIR/opencode"

echo "OpenCode installed: $INSTALL_DIR/opencode"
echo "Version: $("$INSTALL_DIR/opencode" --version 2>&1 | head -n1)"
echo "On PATH as: $BIN_DIR/opencode"
