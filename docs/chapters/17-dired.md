# Dired

Dired is a folder buffer. The cursor line is a file; marks choose files for commands. `l` enters a folder or opens a file, `h` is Meow left motion, `^` goes up.

<div class="diagram"><p class="diagram-title">One Dired line</p><div class="flow"><div class="node accent"><code>Line</code><small>file or folder</small></div><span class="arrow">→</span><div class="node"><code>l or RET</code><small>open</small></div><span class="arrow">→</span><div class="node"><code>m</code><small>mark</small></div><span class="arrow">→</span><div class="node"><code>C / R / D</code><small>copy / rename / delete</small></div><span class="arrow">→</span><div class="node"><code>x</code><small>delete flagged</small></div></div><p class="flow-caption">i inserts a subdirectory. SPC c p turns the listing into editable text (wdired). Q finds and replaces across marked files.</p></div>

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
| Rename in place | <code>SPC c p</code> | wdired |
| Find regexp / replace | `A` / `Q` | Marked files |
| Compress | `Z` | — |
| Shell on file | `!` / `&` | Sync / async |
| Copy filename | `w` | Kill ring |
| Sort / revert | `s` / `g` | — |
| Hide details / subdir | `(` / `$` | <code>SPC m $</code> hides all |
| Quit | `q` | Buried window |

## How to

1. Enter a folder: move to line, press `l`.
2. Go up: `^`.
3. Copy three files: `m` on each, then `C`, type target path.
4. Rename many: <code>SPC c p</code>, edit names inline, finish with <code>SPC c c</code>.
5. Find/replace in marked files: mark with `m`, then `Q`.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>RET</code> | Dired find file | <span class="emacs-key"><code>RET</code></span> | `dired-find-file` · Dired |
| <code>o</code> | Dired find file other window | <span class="emacs-key"><code>o</code></span> | `dired-find-file-other-window` · Dired |
| <code>C-o</code> | Open line | <span class="emacs-key"><code>C-o</code></span> | `dired-display-file` · Dired |
| <code>a</code> | Dired find alternate file | <span class="emacs-key"><code>a</code></span> | `dired-find-alternate-file` · Dired |
| <code>v</code> | Dired view file | <span class="emacs-key"><code>v</code></span> | `dired-view-file` · Dired |
| <code>E</code> | Dired do open | <span class="emacs-key"><code>E</code></span> | `dired-do-open` · Dired |
| <code>W</code> | Browse url of dired file | <span class="emacs-key"><code>W</code></span> | `browse-url-of-dired-file` · Current buffer |
| <code>I</code> | Dired do info | <span class="emacs-key"><code>I</code></span> | `dired-do-info` · Dired |
| <code>q</code> | Quit window | <span class="emacs-key"><code>q</code></span> | `quit-window` · Current buffer |
| <code>n</code> | Dired next line | <span class="emacs-key"><code>n</code></span> | `dired-next-line` · Dired |
| <code>p</code> | Dired previous line | <span class="emacs-key"><code>p</code></span> | `dired-previous-line` · Dired |
| <code>SPC</code> | Dired next line | <span class="emacs-key"><code>SPC</code></span> | `dired-next-line` · Dired |
| <code>S-SPC</code> | Dired previous line | <span class="emacs-key"><code>S-SPC</code></span> | `dired-previous-line` · Dired |
| <code>^</code> | Dired up directory | <span class="emacs-key"><code>^</code></span> | `dired-up-directory` · Dired |
| <code>i</code> | Dired maybe insert subdir | <span class="emacs-key"><code>i</code></span> | `dired-maybe-insert-subdir` · Dired |
| <code>SPC g n</code> | Dired next subdir | <span class="emacs-key"><code>M-C-n</code></span> | `dired-next-subdir` · Dired |
| <code>SPC g p</code> | Dired prev subdir | <span class="emacs-key"><code>M-C-p</code></span> | `dired-prev-subdir` · Dired |
| <code>SPC g u</code> | Dired tree up | <span class="emacs-key"><code>M-C-u</code></span> | `dired-tree-up` · Dired |
| <code>SPC g d</code> | Dired tree down | <span class="emacs-key"><code>M-C-d</code></span> | `dired-tree-down` · Dired |
| <code>SPC m {</code> | Dired prev marked file | <span class="emacs-key"><code>M-{</code></span> | `dired-prev-marked-file` · Dired |
| <code>SPC m }</code> | Dired next marked file | <span class="emacs-key"><code>M-}</code></span> | `dired-next-marked-file` · Dired |
| <code>g</code> | Revert buffer | <span class="emacs-key"><code>g</code></span> | `revert-buffer` · Redisplay |
| <code>s</code> | Dired sort toggle or edit | <span class="emacs-key"><code>s</code></span> | `dired-sort-toggle-or-edit` · Dired |
| <code>h</code> | Meow left | <span class="emacs-key"><code>h</code></span> | `meow-left` · Selection/state |
| <code>l</code> | Dired find file | <span class="emacs-key"><code>l</code></span> | `dired-find-file` · Dired |
| <code>k</code> | Dired do kill lines | <span class="emacs-key"><code>k</code></span> | `dired-do-kill-lines` · Dired |
| <code>m</code> | Dired mark | <span class="emacs-key"><code>m</code></span> | `dired-mark` · Dired |
| <code>u</code> | Dired unmark | <span class="emacs-key"><code>u</code></span> | `dired-unmark` · Dired |
| <code>DEL</code> | Dired unmark backward | <span class="emacs-key"><code>DEL</code></span> | `dired-unmark-backward` · Dired |
| <code>t</code> | Dired toggle marks | <span class="emacs-key"><code>t</code></span> | `dired-toggle-marks` · Dired |
| <code>* t</code> | Dired toggle marks | <span class="emacs-key"><code>* t</code></span> | `dired-toggle-marks` · Dired |
| <code>* s</code> | Dired mark subdir files | <span class="emacs-key"><code>* s</code></span> | `dired-mark-subdir-files` · Dired |
| <code>* /</code> | Dired mark directories | <span class="emacs-key"><code>* /</code></span> | `dired-mark-directories` · Dired |
| <code>* *</code> | Dired mark executables | <span class="emacs-key"><code>* *</code></span> | `dired-mark-executables` · Dired |
| <code>* @</code> | Dired mark symlinks | <span class="emacs-key"><code>* @</code></span> | `dired-mark-symlinks` · Dired |
| <code>% m</code> | Dired mark files regexp | <span class="emacs-key"><code>% m</code></span> | `dired-mark-files-regexp` · Dired |
| <code>U</code> | Dired unmark all marks | <span class="emacs-key"><code>U</code></span> | `dired-unmark-all-marks` · Dired |
| <code>* !</code> | Dired unmark all marks | <span class="emacs-key"><code>* !</code></span> | `dired-unmark-all-marks` · Dired |
| <code>* N</code> | Dired number of marked files | <span class="emacs-key"><code>* N</code></span> | `dired-number-of-marked-files` · Dired |
| <code>C</code> | Dired do copy | <span class="emacs-key"><code>C</code></span> | `dired-do-copy` · Dired |
| <code>R</code> | Dired do rename | <span class="emacs-key"><code>R</code></span> | `dired-do-rename` · Dired |
| <code>D</code> | Dired do delete | <span class="emacs-key"><code>D</code></span> | `dired-do-delete` · Dired |
| <code>d</code> | Dired flag file deletion | <span class="emacs-key"><code>d</code></span> | `dired-flag-file-deletion` · Dired |
| <code>x</code> | Dired do flagged delete | <span class="emacs-key"><code>x</code></span> | `dired-do-flagged-delete` · Dired |
| <code>+</code> | Dired create directory | <span class="emacs-key"><code>+</code></span> | `dired-create-directory` · Dired |
| <code>Z</code> | Dired do compress | <span class="emacs-key"><code>Z</code></span> | `dired-do-compress` · Dired |
| <code>c</code> | Dired do compress to | <span class="emacs-key"><code>c</code></span> | `dired-do-compress-to` · Dired |
| <code>T</code> | Dired do touch | <span class="emacs-key"><code>T</code></span> | `dired-do-touch` · Dired |
| <code>M</code> | Dired do chmod | <span class="emacs-key"><code>M</code></span> | `dired-do-chmod` · Dired |
| <code>G</code> | Dired do chgrp | <span class="emacs-key"><code>G</code></span> | `dired-do-chgrp` · Dired |
| <code>O</code> | Dired do chown | <span class="emacs-key"><code>O</code></span> | `dired-do-chown` · Dired |
| <code>H</code> | Dired do hardlink | <span class="emacs-key"><code>H</code></span> | `dired-do-hardlink` · Dired |
| <code>Y</code> | Dired do relsymlink | <span class="emacs-key"><code>Y</code></span> | `dired-do-relsymlink` · Dired |
| <code>% C</code> | Dired do copy regexp | <span class="emacs-key"><code>% C</code></span> | `dired-do-copy-regexp` · Dired |
| <code>% R</code> | Dired do rename regexp | <span class="emacs-key"><code>% R</code></span> | `dired-do-rename-regexp` · Dired |
| <code>% H</code> | Dired do hardlink regexp | <span class="emacs-key"><code>% H</code></span> | `dired-do-hardlink-regexp` · Dired |
| <code>% Y</code> | Dired do relsymlink regexp | <span class="emacs-key"><code>% Y</code></span> | `dired-do-relsymlink-regexp` · Dired |
| <code>!</code> | Dired do shell command | <span class="emacs-key"><code>!</code></span> | `dired-do-shell-command` · Dired |
| <code>&amp;</code> | Dired do async shell command | <span class="emacs-key"><code>&amp;</code></span> | `dired-do-async-shell-command` · Dired |
| <code>X</code> | Dired do shell command | <span class="emacs-key"><code>X</code></span> | `dired-do-shell-command` · Dired |
| <code>A</code> | Dired do find regexp | <span class="emacs-key"><code>A</code></span> | `dired-do-find-regexp` · Dired |
| <code>Q</code> | Dired do find regexp and replace | <span class="emacs-key"><code>Q</code></span> | `dired-do-find-regexp-and-replace` · Dired |
| <code>w</code> | Dired copy filename as kill | <span class="emacs-key"><code>w</code></span> | `dired-copy-filename-as-kill` · Dired |
| <code>y</code> | Dired show file type | <span class="emacs-key"><code>y</code></span> | `dired-show-file-type` · Dired |
| <code>=</code> | Dired diff | <span class="emacs-key"><code>=</code></span> | `dired-diff` · Dired |
| <code>B</code> | Dired do byte compile | <span class="emacs-key"><code>B</code></span> | `dired-do-byte-compile` · Dired |
| <code>L</code> | Dired do load | <span class="emacs-key"><code>L</code></span> | `dired-do-load` · Dired |
| <code>P</code> | Dired do print | <span class="emacs-key"><code>P</code></span> | `dired-do-print` · Dired |
| <code>.</code> | Dired clean directory | <span class="emacs-key"><code>.</code></span> | `dired-clean-directory` · Dired |
| <code>#</code> | Dired flag auto save files | <span class="emacs-key"><code>#</code></span> | `dired-flag-auto-save-files` · Dired |
| <code>~</code> | Dired flag backup files | <span class="emacs-key"><code>~</code></span> | `dired-flag-backup-files` · Dired |
| <code>(</code> | Dired hide details mode | <span class="emacs-key"><code>(</code></span> | `dired-hide-details-mode` · Dired |
| <code>$</code> | Dired hide subdir | <span class="emacs-key"><code>$</code></span> | `dired-hide-subdir` · Dired |
| <code>SPC m $</code> | Spell word | <span class="emacs-key"><code>M-$</code></span> | `dired-hide-all` · Dired |
| <code>)</code> | Dired gitignore mode | <span class="emacs-key"><code>)</code></span> | `dired-gitignore-mode` · Dired |
| <code>SPC c p</code> | Wdired change to wdired mode | <span class="emacs-key"><code>C-c C-p</code></span> | `wdired-change-to-wdired-mode` · Current buffer |
| <code>SPC c r</code> | Dired rsync | <span class="emacs-key"><code>C-c C-r</code></span> | `dired-rsync` · Dired |
