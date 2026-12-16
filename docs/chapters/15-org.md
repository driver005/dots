# Org

Org is an outline where headings are data. Fold with `TAB`; act from the heading or item under cursor. Tasks, dates, tags, links, code and clocks live in one file.

<div class="diagram"><p class="diagram-title">Org change loop</p><div class="flow"><div class="node accent"><code>M-RET</code><small>new heading</small></div><span class="arrow">→</span><div class="node"><code>C-c C-t</code><small>TODO</small></div><span class="arrow">→</span><div class="node"><code>C-c C-s</code><small>schedule</small></div><span class="arrow">→</span><div class="node"><code>C-c C-q</code><small>tags</small></div><span class="arrow">→</span><div class="node"><code>C-c C-w</code><small>refile</small></div><span class="arrow">→</span><div class="node"><code>C-c o a</code><small>agenda</small></div></div><p class="flow-caption">C-c C-e exports. C-c ' edits a source block. C-c C-v t tangles, C-c C-v e runs code.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Fold / unfold | `TAB` / `S-TAB` | Heading visibility |
| New heading | `M-RET` | Same level |
| New TODO heading | `M-S-RET` | — |
| Cycle TODO | `C-c C-t` | — |
| Schedule / deadline | `C-c C-s` / `C-c C-d` | Dates |
| Tags / refile | `C-c C-q` / `C-c C-w` | Move subtree |
| Context action | `C-c C-c` | Checkbox, table, block |
| Insert / open link | `C-c C-l` / `C-c C-o` | — |
| Edit source block | `C-c '` | Dedicated buffer |
| Export | `C-c C-e` | Dispatch |
| Tangle / run block | `C-c C-v t` / `C-c C-v e` | Babel |
| Clock in / out / jump | `C-c C-x TAB` / `C-c C-x C-o` / `C-c C-x C-j` | Time |
| Archive | `C-c $` | Subtree |

## How to

1. Create a task: `M-RET`, type title, `C-c C-t`, pick TODO.
2. Schedule it: `C-c C-s`, pick a date.
3. Move it into a project: `C-c C-w`, choose heading.
4. Work on a code block: `C-c '` edits it; `C-c C-v e` runs it.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `TAB` | `org-cycle` | Org buffer |
| `S-TAB` | `org-shifttab` | Org buffer |
| `M-RET` | `org-meta-return` | Org buffer |
| `M-S-RET` | `org-insert-todo-heading` | Org buffer |
| `C-c C-t` | `org-todo` | Org buffer |
| `C-c C-s` | `org-schedule` | Org buffer |
| `C-c C-d` | `org-deadline` | Org buffer |
| `C-c C-q` | `org-set-tags-command` | Org buffer |
| `C-c C-w` | `org-refile` | Org buffer |
| `C-c C-c` | `org-ctrl-c-ctrl-c` | Org buffer |
| `C-c C-o` | `org-open-at-point` | Org buffer |
| `C-c C-l` | `org-insert-link` | Org buffer |
| `C-c C-e` | `org-export-dispatch` | Org buffer |
| `C-c '` | `org-edit-special` | Org buffer |
| `C-c C-,` | `org-insert-structure-template` | Org buffer |
| `C-c C-k` | `org-kill-note-or-show-branches` | Org buffer |
| `C-c C-r` | `org-fold-reveal` | Org buffer |
| `C-c /` | `org-sparse-tree` | Org buffer |
| <code>C-c &#92;</code> | `org-match-sparse-tree` | Org buffer |
| `C-c .` | `org-timestamp` | Org buffer |
| `C-c !` | `org-timestamp-inactive` | Org buffer |
| `C-c C-x C-v` | `org-link-preview` | Org buffer |
| `C-c C-x C-l` | `org-latex-preview` | Org buffer |
| `C-c C-x b` | `org-tree-to-indirect-buffer` | Org buffer |
| `C-c $` | `org-archive-subtree` | Org buffer |
| `C-c C-x a` | `org-toggle-archive-tag` | Org buffer |
| `C-c C-x A` | `org-archive-to-archive-sibling` | Org buffer |
| `C-c C-x TAB` | `org-clock-in` | Org buffer |
| `C-c C-x C-o` | `org-clock-out` | Org buffer |
| `C-c C-x C-j` | `org-clock-goto` | Org buffer |
| `C-c C-x C-w` | `org-cut-special` | Org buffer |
| `C-c C-x C-y` | `org-paste-special` | Org buffer |
| `C-c C-v t` | `org-babel-tangle` | Org buffer |
| `C-c C-v e` | `org-babel-execute-maybe` | Org buffer |
| `C-c C-v b` | `org-babel-execute-buffer` | Org buffer |
| `C-c C-v s` | `org-babel-execute-subtree` | Org buffer |
| `C-c C-v n` | `org-babel-next-src-block` | Org buffer |
| `C-c C-v p` | `org-babel-previous-src-block` | Org buffer |
| `C-c C-v g` | `org-babel-goto-named-src-block` | Org buffer |
| <code>C-c &#124;</code> | `org-table-create-or-convert-from-region` | Org buffer |
| `C-c =` | `org-table-eval-formula` | Org buffer |
| `C-c +` | `org-table-sum` | Org buffer |
| `C-c C-x C-n` | `org-next-link` | Org buffer |
| `C-c C-x C-p` | `org-previous-link` | Org buffer |
