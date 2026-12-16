# Dired

Dired is a folder buffer. The cursor line is a file; marks choose files for commands. `l` enters a folder or opens a file, `h` is Meow left motion, `^` goes up.

<div class="diagram"><p class="diagram-title">One Dired line</p><div class="flow"><div class="node accent"><code>Line</code><small>file or folder</small></div><span class="arrow">→</span><div class="node"><code>l or RET</code><small>open</small></div><span class="arrow">→</span><div class="node"><code>m</code><small>mark</small></div><span class="arrow">→</span><div class="node"><code>C / R / D</code><small>copy / rename / delete</small></div><span class="arrow">→</span><div class="node"><code>x</code><small>delete flagged</small></div></div><p class="flow-caption">i inserts a subdirectory. C-c C-p turns the listing into editable text (wdired). Q finds and replaces across marked files.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Open file or folder | `l` or `RET` | l replaces redisplay |
| Open in other window | `o` | — |
| Open and replace listing | `a` | find-alternate-file |
| View read-only | `v` | — |
| Up directory | `^` | Parent |
| Insert subdir | `i` | Inline listing |
| Mark / unmark / toggle | `m` / `u` / `t` | For batch |
| Mark by regexp | `% m` | Pattern |
| Copy / rename / delete | `C` / `R` / `D` | Marked files |
| Delete flagged | `x` | — |
| Create directory | `+` | — |
| Rename in place | `C-c C-p` | wdired |
| Find regexp / replace | `A` / `Q` | Marked files |
| Compress | `Z` | — |
| Shell on file | `!` / `&` | Sync / async |
| Copy filename | `w` | Kill ring |
| Sort / revert | `s` / `g` | — |
| Hide details / subdir | `(` / `$` | `M-$` hides all |
| Quit | `q` | Buried window |

## How to

1. Enter a folder: move to line, press `l`.
2. Go up: `^`.
3. Copy three files: `m` on each, then `C`, type target path.
4. Rename many: `C-c C-p`, edit names inline, finish with `C-c C-c`.
5. Find/replace in marked files: mark with `m`, then `Q`.

## Reference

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
