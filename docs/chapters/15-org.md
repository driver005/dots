# Org

Org is an outline where headings are data. Fold with `TAB`; act from the heading or item under cursor. Tasks, dates, tags, links, code and clocks live in one file.

<div class="diagram"><p class="diagram-title">Org change loop</p><div class="flow"><div class="node accent"><code>SPC m RET</code><small>new heading</small></div><span class="arrow">→</span><div class="node"><code>SPC c t</code><small>TODO</small></div><span class="arrow">→</span><div class="node"><code>SPC c s</code><small>schedule</small></div><span class="arrow">→</span><div class="node"><code>SPC c q</code><small>tags</small></div><span class="arrow">→</span><div class="node"><code>SPC c w</code><small>refile</small></div><span class="arrow">→</span><div class="node"><code>SPC c SPC o SPC a</code><small>agenda</small></div></div><p class="flow-caption">SPC c e exports. SPC c SPC ' edits a source block. SPC c v SPC t tangles, SPC c v SPC e runs code.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Fold / unfold | `TAB` / `S-TAB` | Heading visibility |
| New heading | <code>SPC m RET</code> | Same level |
| New TODO heading | `M-S-RET` | — |
| Cycle TODO | <code>SPC c t</code> | — |
| Schedule / deadline | <code>SPC c s</code> / <code>SPC c d</code> | Dates |
| Tags / refile | <code>SPC c q</code> / <code>SPC c w</code> | Move subtree |
| Context action | <code>SPC c c</code> | Checkbox, table, block |
| Insert / open link | <code>SPC c l</code> / <code>SPC c o</code> | — |
| Edit source block | <code>SPC c SPC '</code> | Dedicated buffer |
| Export | <code>SPC c e</code> | Dispatch |
| Tangle / run block | <code>SPC c v SPC t</code> / <code>SPC c v SPC e</code> | Babel |
| Clock in / out / jump | <code>SPC c x SPC TAB</code> / <code>SPC c x o</code> / <code>SPC c x j</code> | Time |
| Archive | <code>SPC c SPC $</code> | Subtree |

## How to

1. Create a task: <code>SPC m RET</code>, type title, <code>SPC c t</code>, pick TODO.
2. Schedule it: <code>SPC c s</code>, pick a date.
3. Move it into a project: <code>SPC c w</code>, choose heading.
4. Work on a code block: <code>SPC c SPC '</code> edits it; <code>SPC c v SPC e</code> runs it.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>TAB</code> | Org cycle | <span class="emacs-key"><code>TAB</code></span> | `org-cycle` · Org buffer |
| <code>S-TAB</code> | Org shifttab | <span class="emacs-key"><code>S-TAB</code></span> | `org-shifttab` · Org buffer |
| <code>SPC m RET</code> | Org meta return | <span class="emacs-key"><code>M-RET</code></span> | `org-meta-return` · Org buffer |
| <code>M-S-RET</code> | Org insert todo heading | <span class="emacs-key"><code>M-S-RET</code></span> | `org-insert-todo-heading` · Org buffer |
| <code>SPC c t</code> | Org todo | <span class="emacs-key"><code>C-c C-t</code></span> | `org-todo` · Org buffer |
| <code>SPC c s</code> | Org schedule | <span class="emacs-key"><code>C-c C-s</code></span> | `org-schedule` · Org buffer |
| <code>SPC c d</code> | Org deadline | <span class="emacs-key"><code>C-c C-d</code></span> | `org-deadline` · Org buffer |
| <code>SPC c q</code> | Org set tags command | <span class="emacs-key"><code>C-c C-q</code></span> | `org-set-tags-command` · Org buffer |
| <code>SPC c w</code> | Org refile | <span class="emacs-key"><code>C-c C-w</code></span> | `org-refile` · Org buffer |
| <code>SPC c c</code> | Org ctrl c ctrl c | <span class="emacs-key"><code>C-c C-c</code></span> | `org-ctrl-c-ctrl-c` · Org buffer |
| <code>SPC c o</code> | Org open at point | <span class="emacs-key"><code>C-c C-o</code></span> | `org-open-at-point` · Org buffer |
| <code>SPC c l</code> | Config Load | <span class="emacs-key"><code>C-c C-l</code></span> | `org-insert-link` · Org buffer |
| <code>SPC c e</code> | Org export dispatch | <span class="emacs-key"><code>C-c C-e</code></span> | `org-export-dispatch` · Org buffer |
| <code>SPC c SPC '</code> | Org edit special | <span class="emacs-key"><code>C-c '</code></span> | `org-edit-special` · Org buffer |
| <code>SPC c ,</code> | Org insert structure template | <span class="emacs-key"><code>C-c C-,</code></span> | `org-insert-structure-template` · Org buffer |
| <code>SPC c k</code> | Org kill note or show branches | <span class="emacs-key"><code>C-c C-k</code></span> | `org-kill-note-or-show-branches` · Org buffer |
| <code>SPC c r</code> | Org fold reveal | <span class="emacs-key"><code>C-c C-r</code></span> | `org-fold-reveal` · Org buffer |
| <code>SPC c SPC /</code> | Org sparse tree | <span class="emacs-key"><code>C-c /</code></span> | `org-sparse-tree` · Org buffer |
| <code>SPC c SPC &#92;</code> | Org match sparse tree | <span class="emacs-key"><code>C-c &#92;</code></span> | `org-match-sparse-tree` · Org buffer |
| <code>SPC c SPC .</code> | Org timestamp | <span class="emacs-key"><code>C-c .</code></span> | `org-timestamp` · Org buffer |
| <code>SPC c SPC !</code> | Org timestamp inactive | <span class="emacs-key"><code>C-c !</code></span> | `org-timestamp-inactive` · Org buffer |
| <code>SPC c x v</code> | Org link preview | <span class="emacs-key"><code>C-c C-x C-v</code></span> | `org-link-preview` · Org buffer |
| <code>SPC c x l</code> | Org latex preview | <span class="emacs-key"><code>C-c C-x C-l</code></span> | `org-latex-preview` · Org buffer |
| <code>SPC c x SPC b</code> | Org tree to indirect buffer | <span class="emacs-key"><code>C-c C-x b</code></span> | `org-tree-to-indirect-buffer` · Org buffer |
| <code>SPC c SPC $</code> | Org archive subtree | <span class="emacs-key"><code>C-c $</code></span> | `org-archive-subtree` · Org buffer |
| <code>SPC c x SPC a</code> | Org toggle archive tag | <span class="emacs-key"><code>C-c C-x a</code></span> | `org-toggle-archive-tag` · Org buffer |
| <code>SPC c x SPC A</code> | Org archive to archive sibling | <span class="emacs-key"><code>C-c C-x A</code></span> | `org-archive-to-archive-sibling` · Org buffer |
| <code>SPC c x SPC TAB</code> | Org clock in | <span class="emacs-key"><code>C-c C-x TAB</code></span> | `org-clock-in` · Org buffer |
| <code>SPC c x o</code> | Org clock out | <span class="emacs-key"><code>C-c C-x C-o</code></span> | `org-clock-out` · Org buffer |
| <code>SPC c x j</code> | Org clock goto | <span class="emacs-key"><code>C-c C-x C-j</code></span> | `org-clock-goto` · Org buffer |
| <code>SPC c x w</code> | Org cut special | <span class="emacs-key"><code>C-c C-x C-w</code></span> | `org-cut-special` · Org buffer |
| <code>SPC c x y</code> | Org paste special | <span class="emacs-key"><code>C-c C-x C-y</code></span> | `org-paste-special` · Org buffer |
| <code>SPC c v SPC t</code> | Org babel tangle | <span class="emacs-key"><code>C-c C-v t</code></span> | `org-babel-tangle` · Org buffer |
| <code>SPC c v SPC e</code> | Org babel execute maybe | <span class="emacs-key"><code>C-c C-v e</code></span> | `org-babel-execute-maybe` · Org buffer |
| <code>SPC c v SPC b</code> | Org babel execute buffer | <span class="emacs-key"><code>C-c C-v b</code></span> | `org-babel-execute-buffer` · Org buffer |
| <code>SPC c v SPC s</code> | Org babel execute subtree | <span class="emacs-key"><code>C-c C-v s</code></span> | `org-babel-execute-subtree` · Org buffer |
| <code>SPC c v SPC n</code> | Org babel next src block | <span class="emacs-key"><code>C-c C-v n</code></span> | `org-babel-next-src-block` · Org buffer |
| <code>SPC c v SPC p</code> | Org babel previous src block | <span class="emacs-key"><code>C-c C-v p</code></span> | `org-babel-previous-src-block` · Org buffer |
| <code>SPC c v SPC g</code> | Org babel goto named src block | <span class="emacs-key"><code>C-c C-v g</code></span> | `org-babel-goto-named-src-block` · Org buffer |
| <code>SPC c SPC &#124;</code> | Org table create or convert from region | <span class="emacs-key"><code>C-c &#124;</code></span> | `org-table-create-or-convert-from-region` · Org buffer |
| <code>SPC c SPC =</code> | Org table eval formula | <span class="emacs-key"><code>C-c =</code></span> | `org-table-eval-formula` · Org buffer |
| <code>SPC c SPC +</code> | Org table sum | <span class="emacs-key"><code>C-c +</code></span> | `org-table-sum` · Org buffer |
| <code>SPC c x n</code> | Org next link | <span class="emacs-key"><code>C-c C-x C-n</code></span> | `org-next-link` · Org buffer |
| <code>SPC c x p</code> | Org previous link | <span class="emacs-key"><code>C-c C-x C-p</code></span> | `org-previous-link` · Org buffer |
