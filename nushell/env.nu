# env.nu
#
# Installed by:
# version = "0.102.0"
#
# Previously, environment variables were typically configured in `env.nu`.
# In general, most configuration can and should be performed in `config.nu`
# or one of the autoload directories.
#
# This file is generated for backwards compatibility for now.
# It is loaded before config.nu and login.nu
#
# See https://www.nushell.sh/book/configuration.html
#
# Also see `help config env` for more options.
#
# You can remove these comments if you want or leave
# them for future reference.

# 2kabhishek/tdo note-taking CLI ($nu.home-path works on Linux and Windows)
$env.NOTES_DIR = ($nu.home-path | path join "notes")
# Default editor
$env.EDITOR = "nvim"
$env.VISUAL = "nvim"

# uv / pip --user installs land here on both platforms.
let local_bin = ($nu.home-path | path join ".local" "bin")
if ($local_bin | path exists) {
    $env.PATH = ($env.PATH | prepend $local_bin)
}
