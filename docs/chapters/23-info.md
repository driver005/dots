# Info

Info is a hyperlinked manual. Each page is a node with a menu and links. `RET` follows links, `n`/`p` move nodes, `u` goes up, `m` opens menu, `i` searches index.

<div class="diagram"><p class="diagram-title">Info graph</p><div class="flow"><div class="node accent"><code>Node</code><small>manual page</small></div><span class="arrow">→</span><div class="node"><code>RET</code><small>follow link</small></div><span class="arrow">→</span><div class="node"><code>l / r</code><small>history back / forward</small></div><span class="arrow">→</span><div class="node"><code>u</code><small>up</small></div><span class="arrow">→</span><div class="node"><code>m</code><small>menu</small></div></div><p class="flow-caption">n/p next or previous node. g jumps to node by name. i searches index. s searches text. q quits.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Follow link | `RET` | Under point |
| Next / previous node | `n` / `p` | Same level |
| Up | `u` | Parent node |
| Menu | `m` | Table for node |
| Goto node | `g` | By name |
| Index | `i` | Manual index |
| Search | `s` | Text search |
| History back / forward | `l` / `r` | — |
| Table of contents | `T` | Whole manual |
| Top / final node | `<` / `>` | — |
| Quit | `q` | — |

## How to

1. Open a manual: `C-h i`.
2. Follow a link: `RET`.
3. Search manual text: `s`.
4. Go back two pages: `l`, `l`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `RET` | `Info-follow-nearest-node` | Help/Info buffer |
| `TAB` | `Info-next-reference` | Help/Info buffer |
| `M-TAB` | `Info-prev-reference` | Help/Info buffer |
| `n` | `Info-next` | Help/Info buffer |
| `p` | `Info-prev` | Help/Info buffer |
| `u` | `Info-up` | Help/Info buffer |
| `l` | `Info-history-back` | Help/Info buffer |
| `r` | `Info-history-forward` | Help/Info buffer |
| `m` | `Info-menu` | Help/Info buffer |
| `g` | `Info-goto-node` | Help/Info buffer |
| `i` | `Info-index` | Help/Info buffer |
| `s` | `Info-search` | Help/Info buffer |
| `T` | `Info-toc` | Help/Info buffer |
| `<` | `Info-top-node` | Help/Info buffer |
| `>` | `Info-final-node` | Help/Info buffer |
| `[` | `Info-backward-node` | Help/Info buffer |
| `]` | `Info-forward-node` | Help/Info buffer |
| `q` | `quit-window` | Current buffer |
