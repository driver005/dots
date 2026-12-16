# Magit

Magit shows git state as sections. Keys act on the section at point or open a menu. `h` opens every action; `?` is the same dispatch. `s` stages, `u` unstages, `c` commits.

<div class="diagram"><p class="diagram-title">Git loop in Magit</p><div class="flow"><div class="node accent"><code>C-x g</code><small>status</small></div><span class="arrow">→</span><div class="node"><code>s / u</code><small>stage / unstage file</small></div><span class="arrow">→</span><div class="node"><code>c</code><small>commit</small></div><span class="arrow">→</span><div class="node"><code>l</code><small>log</small></div><span class="arrow">→</span><div class="node"><code>P / F / f</code><small>push / pull / fetch</small></div></div><p class="flow-caption">S stages all modified, U unstages all. g refreshes current buffer. G refreshes all. TAB toggles a section.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| All actions | `h` or `?` | Transient menu |
| Stage file / all modified | `s` / `S` | — |
| Unstage file / all | `u` / `U` | — |
| Commit | `c` | Commit buffer |
| Diff / log | `d` / `l` | Refresh: `g` |
| Fetch / pull / push | `f` / `F` / `P` | Remote sync |
| Branch / merge / rebase | `b` / `m` / `r` | — |
| Stash / tag | `z` / `t` | — |
| Cherry-pick / apply | `A` / `a` | — |
| Reset / revert | `X` / `V` | Dangerous |
| Apply / create patch | `w` / `W` | — |
| Run / git command | `!` / `:` | Arbitrary |
| Ediff dwim / ediff | `e` / `E` | Resolve conflicts |
| Refresh current / all | `g` / `G` | — |
| Toggle section | `TAB` | — |
| Visit thing | `RET` | — |
| Browse / copy thing | `C-c C-o` / `C-c C-w` | — |
| Forge | `N` | GitHub/GitLab |

## How to

1. Open status: `C-x g`.
2. Stage one file: move to hunk/file, `s`; unstage `u`.
3. Commit: `c`, write message, finish.
4. Push: `P`, confirm.
5. Forgot a key: `h`.

## Reference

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
