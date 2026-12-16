# Dired

Folder listing. Batch work and file operations. `l` enters, `h` is Meow left.

| Want | Use |
| --- | --- |
| Open file or folder | `l` or `RET` |
| Other window | `o` |
| Up directory | `^` |
| Insert subdir | `i` |
| Mark / unmark / toggle | `m` / `u` / `t` |
| Mark by regexp | `% m` |
| Copy / rename / delete | `C` / `R` / `D` |
| Delete flagged | `x` |
| Create directory | `+` |
| Rename all in place | `C-c C-p` |
| Find regexp in marked files | `A` / `Q` |
| Revert | `g` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `RET` | `dired-find-file` | Dired |
| `o` | `dired-find-file-other-window` | Dired |
| `C-o` | `dired-display-file` | Dired |
| `a` | `dired-find-alternate-file` | Dired |
| `v` | `dired-view-file` | Dired |
| `E` | `dired-do-open` | Dired |
| `W` | `browse-url-of-dired-file` | Current buffer |
| `I` | `dired-do-info` | Dired |
| `q` | `quit-window` | Current buffer |
| `n` | `dired-next-line` | Dired |
| `p` | `dired-previous-line` | Dired |
| `SPC` | `dired-next-line` | Dired |
| `S-SPC` | `dired-previous-line` | Dired |
| `^` | `dired-up-directory` | Dired |
| `i` | `dired-maybe-insert-subdir` | Dired |
| `M-C-n` | `dired-next-subdir` | Dired |
| `M-C-p` | `dired-prev-subdir` | Dired |
| `M-C-u` | `dired-tree-up` | Dired |
| `M-C-d` | `dired-tree-down` | Dired |
| `M-{` | `dired-prev-marked-file` | Dired |
| `M-}` | `dired-next-marked-file` | Dired |
| `g` | `revert-buffer` | Redisplay |
| `s` | `dired-sort-toggle-or-edit` | Dired |
| `h` | `meow-left` | Selection/state |
| `l` | `dired-find-file` | Dired |
| `k` | `dired-do-kill-lines` | Dired |
| `m` | `dired-mark` | Dired |
| `u` | `dired-unmark` | Dired |
| `DEL` | `dired-unmark-backward` | Dired |
| `t` | `dired-toggle-marks` | Dired |
| `* t` | `dired-toggle-marks` | Dired |
| `* s` | `dired-mark-subdir-files` | Dired |
| `* /` | `dired-mark-directories` | Dired |
| `* *` | `dired-mark-executables` | Dired |
| `* @` | `dired-mark-symlinks` | Dired |
| `% m` | `dired-mark-files-regexp` | Dired |
| `U` | `dired-unmark-all-marks` | Dired |
| `* !` | `dired-unmark-all-marks` | Dired |
| `* N` | `dired-number-of-marked-files` | Dired |
| `C` | `dired-do-copy` | Dired |
| `R` | `dired-do-rename` | Dired |
| `D` | `dired-do-delete` | Dired |
| `d` | `dired-flag-file-deletion` | Dired |
| `x` | `dired-do-flagged-delete` | Dired |
| `+` | `dired-create-directory` | Dired |
| `Z` | `dired-do-compress` | Dired |
| `c` | `dired-do-compress-to` | Dired |
| `T` | `dired-do-touch` | Dired |
| `M` | `dired-do-chmod` | Dired |
| `G` | `dired-do-chgrp` | Dired |
| `O` | `dired-do-chown` | Dired |
| `H` | `dired-do-hardlink` | Dired |
| `Y` | `dired-do-relsymlink` | Dired |
| `% C` | `dired-do-copy-regexp` | Dired |
| `% R` | `dired-do-rename-regexp` | Dired |
| `% H` | `dired-do-hardlink-regexp` | Dired |
| `% Y` | `dired-do-relsymlink-regexp` | Dired |
| `!` | `dired-do-shell-command` | Dired |
| `&` | `dired-do-async-shell-command` | Dired |
| `X` | `dired-do-shell-command` | Dired |
| `A` | `dired-do-find-regexp` | Dired |
| `Q` | `dired-do-find-regexp-and-replace` | Dired |
| `w` | `dired-copy-filename-as-kill` | Dired |
| `y` | `dired-show-file-type` | Dired |
| `=` | `dired-diff` | Dired |
| `B` | `dired-do-byte-compile` | Dired |
| `L` | `dired-do-load` | Dired |
| `P` | `dired-do-print` | Dired |
| `.` | `dired-clean-directory` | Dired |
| `#` | `dired-flag-auto-save-files` | Dired |
| `~` | `dired-flag-backup-files` | Dired |
| `(` | `dired-hide-details-mode` | Dired |
| `$` | `dired-hide-subdir` | Dired |
| `M-$` | `dired-hide-all` | Dired |
| `)` | `dired-gitignore-mode` | Dired |
| `C-c C-p` | `wdired-change-to-wdired-mode` | Current buffer |
| `C-c C-r` | `dired-rsync` | Dired |
