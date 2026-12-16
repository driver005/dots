# Magit

Git status buffer. `h` opens every Magit action.

| Want | Use |
| --- | --- |
| All actions | `h` or `?` |
| Stage / unstage | `s` / `u` (all: `S` / `U`) |
| Commit | `c` |
| Diff / log | `d` / `l` |
| Fetch / pull / push | `f` / `F` / `P` |
| Branch / merge / rebase | `b` / `m` / `r` |
| Stash / tag | `z` / `t` |
| Reset / revert | `X` / `V` |
| Run command / git command | `!` / `:` |
| Refresh | `g` / `G` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `TAB` | `magit-section-toggle` | Magit |
| `RET` | `magit-visit-thing` | Magit |
| `g` | `magit-refresh` | Magit |
| `G` | `magit-refresh-all` | Magit |
| `s` | `magit-stage-files` | Magit |
| `S` | `magit-stage-modified` | Magit |
| `u` | `magit-unstage-files` | Magit |
| `U` | `magit-unstage-all` | Magit |
| `c` | `magit-commit` | Magit |
| `d` | `magit-diff` | Magit |
| `l` | `magit-log` | Magit |
| `L` | `magit-log-refresh` | Magit |
| `f` | `magit-fetch` | Magit |
| `F` | `magit-pull` | Magit |
| `P` | `magit-push` | Magit |
| `b` | `magit-branch` | Magit |
| `m` | `magit-merge` | Magit |
| `r` | `magit-rebase` | Magit |
| `z` | `magit-stash` | Magit |
| `t` | `magit-tag` | Magit |
| `A` | `magit-cherry-pick` | Magit |
| `a` | `magit-cherry-apply` | Magit |
| `X` | `magit-reset` | Magit |
| `V` | `magit-revert` | Magit |
| `w` | `magit-am` | Magit |
| `W` | `magit-patch` | Magit |
| `!` | `magit-run` | Magit |
| `:` | `magit-git-command` | Magit |
| `e` | `magit-ediff-dwim` | Magit |
| `E` | `magit-ediff` | Magit |
| `y` | `magit-show-refs` | Magit |
| `i` | `magit-gitignore` | Magit |
| `C-c C-o` | `magit-browse-thing` | Magit |
| `C-c C-w` | `magit-copy-thing` | Magit |
| `n` | `magit-section-forward` | Magit |
| `p` | `magit-section-backward` | Magit |
| `M-n` | `magit-section-forward-sibling` | Magit |
| `M-p` | `magit-section-backward-sibling` | Magit |
| `^` | `magit-section-up` | Magit |
| `1` | `magit-section-show-level-1` | Magit |
| `2` | `magit-section-show-level-2` | Magit |
| `3` | `magit-section-show-level-3` | Magit |
| `4` | `magit-section-show-level-4` | Magit |
| `q` | `magit-mode-bury-buffer` | Magit |
| `h` | `magit-dispatch` | Magit |
| `?` | `magit-dispatch` | Magit |
