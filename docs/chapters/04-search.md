# Search and replace

Search depends on what you know: text in this buffer, text in the project, or a symbol reference. Replace adds a choice between plain and visual regexp.

<div class="diagram"><p class="diagram-title">Pick a search</p><div class="branches"><div class="branch"><p class="branch-label">text in this buffer</p><div class="node"><code>M-s l</code><small>forward preview</small></div><div class="node"><code>C-r</code><small>backward isearch</small></div></div><div class="branch"><p class="branch-label">text in the project</p><div class="node"><code>C-c r</code><small>ripgrep</small></div><div class="node"><code>C-x p g</code><small>project regexp</small></div></div><div class="branch"><p class="branch-label">symbol references</p><div class="node"><code>M-?</code><small>xref references</small></div></div><div class="branch"><p class="branch-label">replace</p><div class="node"><code>M-%</code><small>plain</small></div><div class="node"><code>C-c q</code><small>visual regexp</small></div><div class="node"><code>C-M-%</code><small>regexp</small></div></div></div><p class="flow-caption">M-s o lists matches in an Occur buffer; press e there to edit the list.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Backward incremental | `C-r` | isearch backward |
| Forward search with preview | `M-s l` | consult-line |
| Search symbol at point | `M-s .` | Starts with current symbol |
| Match list | `M-s o`, then `e` | Occur; edit list mode |
| Plain replace | `M-%` | anzu query replace |
| Regexp replace | `C-M-%` | anzu regexp replace |
| Visual regexp | `C-c q` | vr/query-replace |
| Project text | `C-c r` | consult-ripgrep |
| Project regexp | `C-x p g` | project-find-regexp |
| Project replace | `C-x p r` | project query replace |

## How to

1. Replace in this buffer: put point on the word, `M-%`, confirm FROM, type TO, `RET`, then `!` for all.
2. Preview matches first: `M-s l`, type, move in the list, `RET` to jump.
3. Search the project: `C-c r`, type text, pick a hit.
4. Review matches: `M-s o`, then `e` to edit the list, `C-c C-c` to apply.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-r` | `isearch-backward` | Current buffer |
| `C-M-s` | `isearch-forward-regexp` | Current buffer |
| `C-M-r` | `isearch-backward-regexp` | Current buffer |
| `M-s l` | `consult-line` | Vertico |
| `M-s .` | `isearch-forward-symbol-at-point` | Current buffer |
| `M-s o` | `occur` | Occur buffer |
| `M-%` | `anzu-query-replace` | Current buffer |
| `C-M-%` | `anzu-query-replace-regexp` | Current buffer |
| `C-c q` | `vr/query-replace` | Current buffer |
| `C-c r` | `consult-ripgrep` | Vertico + rg |
| `C-x p g` | `project-find-regexp` | Vertico |
| `C-x p r` | `project-query-replace-regexp` | Vertico |
