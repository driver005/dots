# Moving and marking

In Meow normal, moving selects. In motion state it only moves. Emacs mark commands create a region without Meow selection; they still work everywhere.

<div class="diagram"><p class="diagram-title">Move or select</p><div class="flow"><div class="node accent"><code>h j k l</code><small>Meow motion</small></div><span class="arrow">→</span><div class="node"><code>Normal</code><small>moves and selects</small></div><span class="arrow">→</span><div class="node"><code>Command</code><small>acts on selection</small></div><span class="arrow">→</span><div class="node"><code>Motion state</code><small>moves only</small></div></div><p class="flow-caption">Use C-a / C-e for smart line boundaries and M-g g to jump to a known line.</p></div>

## Pick between

| Want | Use | Notes |
| --- | --- | --- |
| Line start / end | `C-a` / `C-e` | mwim, smarter than stock |
| Char / line | Meow `h` `l` / `j` `k` | Normal selects, motion moves |
| Word | `M-f` / `M-b` | Also `w` / `e` select in Meow |
| Sentence | `M-a` / `M-e` | Global |
| Page | `C-v` / `M-v` | Scroll and move |
| Buffer start / end | `M-<` / `M->` | — |
| Go to line | `M-g g` | Vertico prompt |
| Mark word / paragraph | `M-@` / `M-h` | Emacs mark, not Meow |
| Whole buffer | `C-x h` | Marks everything |
| Jump to mark | `C-x C-x` | Exchange point and mark |

## How to

1. Jump to line 120: `M-g g`, type 120, `RET`.
2. Select a paragraph: `M-h`.
3. Go back to where point was: `C-x C-x`.
4. Mark the whole buffer: `C-x h`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-a` | `mwim-beginning` | Current buffer |
| `C-e` | `mwim-end` | Current buffer |
| `M-f` | `forward-word` | Current buffer |
| `M-b` | `backward-word` | Current buffer |
| `M-a` | `backward-sentence` | Current buffer |
| `M-e` | `forward-sentence` | Current buffer |
| `C-v` | `scroll-up-command` | Current buffer |
| `M-v` | `scroll-down-command` | Current buffer |
| `M-<` | `beginning-of-buffer` | Current buffer |
| `M->` | `end-of-buffer` | Current buffer |
| `C-l` | `recenter-top-bottom` | Current buffer |
| `M-g g` | `consult-goto-line` | Vertico |
| `M-g c` | `goto-char` | Current buffer |
| `M-@` | `mark-word` | Current buffer |
| `M-h` | `mark-paragraph` | Current buffer |
