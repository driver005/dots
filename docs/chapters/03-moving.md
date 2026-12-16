# Moving and marking

In Meow normal, moving selects. In motion state it only moves. Emacs mark commands create a region without Meow selection; they still work everywhere.

<div class="diagram"><p class="diagram-title">Move or select</p><div class="flow"><div class="node accent"><code>h j k l</code><small>Meow motion</small></div><span class="arrow">→</span><div class="node"><code>Normal</code><small>moves and selects</small></div><span class="arrow">→</span><div class="node"><code>Command</code><small>acts on selection</small></div><span class="arrow">→</span><div class="node"><code>Motion state</code><small>moves only</small></div></div><p class="flow-caption">Use C-a / C-e for smart line boundaries and SPC m g SPC g to jump to a known line.</p></div>

## Pick between

| Want | Use | Notes |
| --- | --- | --- |
| Line start / end | `C-a` / `C-e` | mwim, smarter than stock |
| Char / line | Meow `h` `l` / `j` `k` | Normal selects, motion moves |
| Word | <code>SPC m f</code> / <code>SPC m b</code> | Also `w` / `e` select in Meow |
| Sentence | <code>SPC m a</code> / <code>SPC m e</code> | Global |
| Page | `C-v` / <code>SPC m v</code> | Scroll and move |
| Buffer start / end | <code>SPC m &lt;</code> / <code>SPC m &gt;</code> | — |
| Go to line | <code>SPC m g SPC g</code> | Vertico prompt |
| Mark word / paragraph | <code>SPC m @</code> / <code>SPC m h</code> | Emacs mark, not Meow |
| Whole buffer | <code>SPC x SPC h</code> | Marks everything |
| Jump to mark | <code>SPC x x</code> | Exchange point and mark |

## How to

1. Jump to line 120: <code>SPC m g SPC g</code>, type 120, `RET`.
2. Select a paragraph: <code>SPC m h</code>.
3. Go back to where point was: <code>SPC x x</code>.
4. Mark the whole buffer: <code>SPC x SPC h</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>C-a</code> | Line start | <span class="emacs-key"><code>C-a</code></span> | `mwim-beginning` · Current buffer |
| <code>C-e</code> | Line end | <span class="emacs-key"><code>C-e</code></span> | `mwim-end` · Current buffer |
| <code>SPC m f</code> | Forward word | <span class="emacs-key"><code>M-f</code></span> | `forward-word` · Current buffer |
| <code>SPC m b</code> | Back word | <span class="emacs-key"><code>M-b</code></span> | `backward-word` · Current buffer |
| <code>SPC m a</code> | Sentence back | <span class="emacs-key"><code>M-a</code></span> | `backward-sentence` · Current buffer |
| <code>SPC m e</code> | Sentence forward | <span class="emacs-key"><code>M-e</code></span> | `forward-sentence` · Current buffer |
| <code>C-v</code> | Page down | <span class="emacs-key"><code>C-v</code></span> | `scroll-up-command` · Current buffer |
| <code>SPC m v</code> | Page up | <span class="emacs-key"><code>M-v</code></span> | `scroll-down-command` · Current buffer |
| <code>SPC m &lt;</code> | Buffer top | <span class="emacs-key"><code>M-&lt;</code></span> | `beginning-of-buffer` · Current buffer |
| <code>SPC m &gt;</code> | Buffer end | <span class="emacs-key"><code>M-&gt;</code></span> | `end-of-buffer` · Current buffer |
| <code>C-l</code> | Recenter | <span class="emacs-key"><code>C-l</code></span> | `recenter-top-bottom` · Current buffer |
| <code>SPC m g SPC g</code> | Go to line | <span class="emacs-key"><code>M-g g</code></span> | `consult-goto-line` · Vertico |
| <code>SPC m g SPC c</code> | Go to char | <span class="emacs-key"><code>M-g c</code></span> | `goto-char` · Current buffer |
| <code>SPC m @</code> | Mark word | <span class="emacs-key"><code>M-@</code></span> | `mark-word` · Current buffer |
| <code>SPC m h</code> | Mark paragraph | <span class="emacs-key"><code>M-h</code></span> | `mark-paragraph` · Current buffer |
