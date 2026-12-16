# Search and replace

Search depends on what you know: text in this buffer, text in the project, or a symbol reference. Replace adds a choice between plain and visual regexp.

<div class="diagram"><p class="diagram-title">Pick a search</p><div class="branches"><div class="branch"><p class="branch-label">text in this buffer</p><div class="node"><code>SPC m s SPC l</code><small>forward preview</small></div><div class="node"><code>C-r</code><small>backward isearch</small></div></div><div class="branch"><p class="branch-label">text in the project</p><div class="node"><code>SPC c SPC r</code><small>ripgrep</small></div><div class="node"><code>SPC x SPC p SPC g</code><small>project regexp</small></div></div><div class="branch"><p class="branch-label">symbol references</p><div class="node"><code>SPC m ?</code><small>xref references</small></div></div><div class="branch"><p class="branch-label">replace</p><div class="node"><code>SPC m %</code><small>plain</small></div><div class="node"><code>SPC c SPC q</code><small>visual regexp</small></div><div class="node"><code>SPC g %</code><small>regexp</small></div></div></div><p class="flow-caption">SPC m s SPC o lists matches in an Occur buffer; press e there to edit the list.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Backward incremental | `C-r` | isearch backward |
| Forward search with preview | <code>SPC m s SPC l</code> | consult-line |
| Search symbol at point | <code>SPC m s SPC .</code> | Starts with current symbol |
| Match list | <code>SPC m s SPC o</code>, then `e` | Occur; edit list mode |
| Plain replace | <code>SPC m %</code> | anzu query replace |
| Regexp replace | <code>SPC g %</code> | anzu regexp replace |
| Visual regexp | <code>SPC c SPC q</code> | vr/query-replace |
| Project text | <code>SPC c SPC r</code> | consult-ripgrep |
| Project regexp | <code>SPC x SPC p SPC g</code> | project-find-regexp |
| Project replace | <code>SPC x SPC p SPC r</code> | project query replace |

## How to

1. Replace in this buffer: put point on the word, <code>SPC m %</code>, confirm FROM, type TO, `RET`, then `!` for all.
2. Preview matches first: <code>SPC m s SPC l</code>, type, move in the list, `RET` to jump.
3. Search the project: <code>SPC c SPC r</code>, type text, pick a hit.
4. Review matches: <code>SPC m s SPC o</code>, then `e` to edit the list, <code>SPC c c</code> to apply.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>C-r</code> | Reverse search | <span class="emacs-key"><code>C-r</code></span> | `isearch-backward` · Current buffer |
| <code>SPC g s</code> | Regex search forward | <span class="emacs-key"><code>C-M-s</code></span> | `isearch-forward-regexp` · Current buffer |
| <code>SPC g r</code> | Regex search backward | <span class="emacs-key"><code>C-M-r</code></span> | `isearch-backward-regexp` · Current buffer |
| <code>SPC m s SPC l</code> | Search lines | <span class="emacs-key"><code>M-s l</code></span> | `consult-line` · Vertico |
| <code>SPC m s SPC .</code> | Search symbol | <span class="emacs-key"><code>M-s .</code></span> | `isearch-forward-symbol-at-point` · Current buffer |
| <code>SPC m s SPC o</code> | Occur list | <span class="emacs-key"><code>M-s o</code></span> | `occur` · Occur buffer |
| <code>SPC m %</code> | Replace percent | <span class="emacs-key"><code>M-%</code></span> | `anzu-query-replace` · Current buffer |
| <code>SPC g %</code> | Regex replace percent | <span class="emacs-key"><code>C-M-%</code></span> | `anzu-query-replace-regexp` · Current buffer |
| <code>SPC c SPC q</code> | Query replace | <span class="emacs-key"><code>C-c q</code></span> | `vr/query-replace` · Current buffer |
| <code>SPC c SPC r</code> | Ripgrep | <span class="emacs-key"><code>C-c r</code></span> | `consult-ripgrep` · Vertico + rg |
| <code>SPC x SPC p SPC g</code> | Project grep | <span class="emacs-key"><code>C-x p g</code></span> | `project-find-regexp` · Vertico |
| <code>SPC x SPC p SPC r</code> | Project replace | <span class="emacs-key"><code>C-x p r</code></span> | `project-query-replace-regexp` · Vertico |
