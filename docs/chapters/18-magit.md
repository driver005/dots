# Magit

Magit shows git state as sections. Keys act on the section at point or open a menu. `h` opens every action; `?` is the same dispatch. `s` stages, `u` unstages, `c` commits.

<div class="diagram"><p class="diagram-title">Git loop in Magit</p><div class="flow"><div class="node accent"><code>SPC x SPC g</code><small>status</small></div><span class="arrow">→</span><div class="node"><code>s / u</code><small>stage / unstage file</small></div><span class="arrow">→</span><div class="node"><code>c</code><small>commit</small></div><span class="arrow">→</span><div class="node"><code>l</code><small>log</small></div><span class="arrow">→</span><div class="node"><code>P / F / f</code><small>push / pull / fetch</small></div></div><p class="flow-caption">S stages all modified, U unstages all. g refreshes current buffer. G refreshes all. TAB toggles a section.</p></div>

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
| Browse / copy thing | <code>SPC c o</code> / <code>SPC c w</code> | — |
| Forge | `N` | GitHub/GitLab |

## How to

1. Open status: <code>SPC x SPC g</code>.
2. Stage one file: move to hunk/file, `s`; unstage `u`.
3. Commit: `c`, write message, finish.
4. Push: `P`, confirm.
5. Forgot a key: `h`.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>TAB</code> | Magit section toggle | <span class="emacs-key"><code>TAB</code></span> | `magit-section-toggle` · Magit |
| <code>RET</code> | Magit visit thing | <span class="emacs-key"><code>RET</code></span> | `magit-visit-thing` · Magit |
| <code>g</code> | Magit refresh | <span class="emacs-key"><code>g</code></span> | `magit-refresh` · Magit |
| <code>G</code> | Magit refresh all | <span class="emacs-key"><code>G</code></span> | `magit-refresh-all` · Magit |
| <code>s</code> | Magit stage files | <span class="emacs-key"><code>s</code></span> | `magit-stage-files` · Magit |
| <code>S</code> | Magit stage modified | <span class="emacs-key"><code>S</code></span> | `magit-stage-modified` · Magit |
| <code>u</code> | Magit unstage files | <span class="emacs-key"><code>u</code></span> | `magit-unstage-files` · Magit |
| <code>U</code> | Magit unstage all | <span class="emacs-key"><code>U</code></span> | `magit-unstage-all` · Magit |
| <code>c</code> | Magit commit | <span class="emacs-key"><code>c</code></span> | `magit-commit` · Magit |
| <code>d</code> | Magit diff | <span class="emacs-key"><code>d</code></span> | `magit-diff` · Magit |
| <code>l</code> | Magit log | <span class="emacs-key"><code>l</code></span> | `magit-log` · Magit |
| <code>L</code> | Magit log refresh | <span class="emacs-key"><code>L</code></span> | `magit-log-refresh` · Magit |
| <code>f</code> | Magit fetch | <span class="emacs-key"><code>f</code></span> | `magit-fetch` · Magit |
| <code>F</code> | Magit pull | <span class="emacs-key"><code>F</code></span> | `magit-pull` · Magit |
| <code>P</code> | Magit push | <span class="emacs-key"><code>P</code></span> | `magit-push` · Magit |
| <code>b</code> | Magit branch | <span class="emacs-key"><code>b</code></span> | `magit-branch` · Magit |
| <code>m</code> | Magit merge | <span class="emacs-key"><code>m</code></span> | `magit-merge` · Magit |
| <code>r</code> | Magit rebase | <span class="emacs-key"><code>r</code></span> | `magit-rebase` · Magit |
| <code>z</code> | Magit stash | <span class="emacs-key"><code>z</code></span> | `magit-stash` · Magit |
| <code>t</code> | Magit tag | <span class="emacs-key"><code>t</code></span> | `magit-tag` · Magit |
| <code>A</code> | Magit cherry pick | <span class="emacs-key"><code>A</code></span> | `magit-cherry-pick` · Magit |
| <code>a</code> | Magit cherry apply | <span class="emacs-key"><code>a</code></span> | `magit-cherry-apply` · Magit |
| <code>X</code> | Magit reset | <span class="emacs-key"><code>X</code></span> | `magit-reset` · Magit |
| <code>V</code> | Magit revert | <span class="emacs-key"><code>V</code></span> | `magit-revert` · Magit |
| <code>w</code> | Magit am | <span class="emacs-key"><code>w</code></span> | `magit-am` · Magit |
| <code>W</code> | Magit patch | <span class="emacs-key"><code>W</code></span> | `magit-patch` · Magit |
| <code>!</code> | Magit run | <span class="emacs-key"><code>!</code></span> | `magit-run` · Magit |
| <code>:</code> | Magit git command | <span class="emacs-key"><code>:</code></span> | `magit-git-command` · Magit |
| <code>e</code> | Magit ediff dwim | <span class="emacs-key"><code>e</code></span> | `magit-ediff-dwim` · Magit |
| <code>E</code> | Magit ediff | <span class="emacs-key"><code>E</code></span> | `magit-ediff` · Magit |
| <code>y</code> | Magit show refs | <span class="emacs-key"><code>y</code></span> | `magit-show-refs` · Magit |
| <code>i</code> | Magit gitignore | <span class="emacs-key"><code>i</code></span> | `magit-gitignore` · Magit |
| <code>SPC c o</code> | Magit browse thing | <span class="emacs-key"><code>C-c C-o</code></span> | `magit-browse-thing` · Magit |
| <code>SPC c w</code> | Magit copy thing | <span class="emacs-key"><code>C-c C-w</code></span> | `magit-copy-thing` · Magit |
| <code>n</code> | Magit section forward | <span class="emacs-key"><code>n</code></span> | `magit-section-forward` · Magit |
| <code>p</code> | Magit section backward | <span class="emacs-key"><code>p</code></span> | `magit-section-backward` · Magit |
| <code>SPC m n</code> | Magit section forward sibling | <span class="emacs-key"><code>M-n</code></span> | `magit-section-forward-sibling` · Magit |
| <code>SPC m p</code> | Magit section backward sibling | <span class="emacs-key"><code>M-p</code></span> | `magit-section-backward-sibling` · Magit |
| <code>^</code> | Magit section up | <span class="emacs-key"><code>^</code></span> | `magit-section-up` · Magit |
| <code>1</code> | Magit section show level 1 | <span class="emacs-key"><code>1</code></span> | `magit-section-show-level-1` · Magit |
| <code>2</code> | Magit section show level 2 | <span class="emacs-key"><code>2</code></span> | `magit-section-show-level-2` · Magit |
| <code>3</code> | Magit section show level 3 | <span class="emacs-key"><code>3</code></span> | `magit-section-show-level-3` · Magit |
| <code>4</code> | Magit section show level 4 | <span class="emacs-key"><code>4</code></span> | `magit-section-show-level-4` · Magit |
| <code>q</code> | Magit mode bury buffer | <span class="emacs-key"><code>q</code></span> | `magit-mode-bury-buffer` · Magit |
| <code>h</code> | Magit dispatch | <span class="emacs-key"><code>h</code></span> | `magit-dispatch` · Magit |
| <code>?</code> | Magit dispatch | <span class="emacs-key"><code>?</code></span> | `magit-dispatch` · Magit |
