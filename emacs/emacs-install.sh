#!/usr/bin/env bash
# Deprecated: Emacs setup now uses Centaur, not Doom. Kept as a redirect so an
# old invocation does not install Doom again.
set -euo pipefail
exec "$(dirname "${BASH_SOURCE[0]}")/centaur-install.sh" "$@"
