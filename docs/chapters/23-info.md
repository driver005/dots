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

1. Open a manual: <code>SPC h SPC i</code>.
2. Follow a link: `RET`.
3. Search manual text: `s`.
4. Go back two pages: `l`, `l`.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>RET</code> | Info follow nearest node | <span class="emacs-key"><code>RET</code></span> | `Info-follow-nearest-node` · Help/Info buffer |
| <code>TAB</code> | Info next reference | <span class="emacs-key"><code>TAB</code></span> | `Info-next-reference` · Help/Info buffer |
| <code>SPC m TAB</code> | Info prev reference | <span class="emacs-key"><code>M-TAB</code></span> | `Info-prev-reference` · Help/Info buffer |
| <code>n</code> | Info next | <span class="emacs-key"><code>n</code></span> | `Info-next` · Help/Info buffer |
| <code>p</code> | Info prev | <span class="emacs-key"><code>p</code></span> | `Info-prev` · Help/Info buffer |
| <code>u</code> | Info up | <span class="emacs-key"><code>u</code></span> | `Info-up` · Help/Info buffer |
| <code>l</code> | Info history back | <span class="emacs-key"><code>l</code></span> | `Info-history-back` · Help/Info buffer |
| <code>r</code> | Info history forward | <span class="emacs-key"><code>r</code></span> | `Info-history-forward` · Help/Info buffer |
| <code>m</code> | Info menu | <span class="emacs-key"><code>m</code></span> | `Info-menu` · Help/Info buffer |
| <code>g</code> | Info goto node | <span class="emacs-key"><code>g</code></span> | `Info-goto-node` · Help/Info buffer |
| <code>i</code> | Info index | <span class="emacs-key"><code>i</code></span> | `Info-index` · Help/Info buffer |
| <code>s</code> | Info search | <span class="emacs-key"><code>s</code></span> | `Info-search` · Help/Info buffer |
| <code>T</code> | Info toc | <span class="emacs-key"><code>T</code></span> | `Info-toc` · Help/Info buffer |
| <code>&lt;</code> | Info top node | <span class="emacs-key"><code>&lt;</code></span> | `Info-top-node` · Help/Info buffer |
| <code>&gt;</code> | Info final node | <span class="emacs-key"><code>&gt;</code></span> | `Info-final-node` · Help/Info buffer |
| <code>[</code> | Info backward node | <span class="emacs-key"><code>[</code></span> | `Info-backward-node` · Help/Info buffer |
| <code>]</code> | Info forward node | <span class="emacs-key"><code>]</code></span> | `Info-forward-node` · Help/Info buffer |
| <code>q</code> | Quit window | <span class="emacs-key"><code>q</code></span> | `quit-window` · Current buffer |
