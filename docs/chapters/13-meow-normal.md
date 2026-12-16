# Meow normal state

Normal is the control state. Motion selects first; command acts on that selection. There is no visual mode. `i` enters insert, `ESC` returns, `SPC` opens keypad.

<div class="diagram"><p class="diagram-title">Selection first</p><div class="flow"><div class="node accent"><code>Motion</code><small>h j k l, w, x</small></div><span class="arrow">→</span><div class="node"><code>Selection</code><small>active region</small></div><span class="arrow">→</span><div class="node"><code>Operator</code><small>s, S, c, r, y, p</small></div></div><p class="flow-caption">Normal --i--> Insert --ESC--> Normal. Normal --SPC--> Keypad --ESC--> Normal. Digits 0-9 extend selection by N units.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Select word / symbol / line | `w` / `W` / `x` | Then operator |
| Move | `h` `j` `k` `l` | Selects in normal |
| Insert text | `i` | `ESC` back to normal |
| Append after cursor | `a` | — |
| Open line below / above | `A` / `I` | Opens in insert |
| Kill selection | `s` | Kill ring |
| Delete selection no kill ring | `S` | Keeps clipboard |
| Copy selection to kill ring | `y` | — |
| Yank | `p` | Paste |
| Replace selection with clipboard | `r` | — |
| Undo | `u` | `U` undo in selection |
| Cancel selection | `g` | — |
| Search / visit | `n` / `v` | — |
| Open keypad | `SPC` | No modifiers |
| Repeat | `'` | Repeat last command |

## How to

1. Select a word: `w`; kill: `s`; paste: `p`.
2. Insert text: `i`, type, `ESC`.
3. Delete without clipboard: select, `S`.
4. Cancel a selection and start over: `g`.
5. Type a chord without Ctrl: `SPC` then keypad keys.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>0</code> | Meow expand 0 | <span class="emacs-key"><code>0</code></span> | `meow-expand-0` · Selection/state |
| <code>1</code> | Meow expand 1 | <span class="emacs-key"><code>1</code></span> | `meow-expand-1` · Selection/state |
| <code>2</code> | Meow expand 2 | <span class="emacs-key"><code>2</code></span> | `meow-expand-2` · Selection/state |
| <code>3</code> | Meow expand 3 | <span class="emacs-key"><code>3</code></span> | `meow-expand-3` · Selection/state |
| <code>4</code> | Meow expand 4 | <span class="emacs-key"><code>4</code></span> | `meow-expand-4` · Selection/state |
| <code>5</code> | Meow expand 5 | <span class="emacs-key"><code>5</code></span> | `meow-expand-5` · Selection/state |
| <code>6</code> | Meow expand 6 | <span class="emacs-key"><code>6</code></span> | `meow-expand-6` · Selection/state |
| <code>7</code> | Meow expand 7 | <span class="emacs-key"><code>7</code></span> | `meow-expand-7` · Selection/state |
| <code>8</code> | Meow expand 8 | <span class="emacs-key"><code>8</code></span> | `meow-expand-8` · Selection/state |
| <code>9</code> | Meow expand 9 | <span class="emacs-key"><code>9</code></span> | `meow-expand-9` · Selection/state |
| <code>-</code> | Negative argument | <span class="emacs-key"><code>-</code></span> | `negative-argument` · Current buffer |
| <code>;</code> | Meow reverse | <span class="emacs-key"><code>;</code></span> | `meow-reverse` · Selection/state |
| <code>,</code> | Meow inner of thing | <span class="emacs-key"><code>,</code></span> | `meow-inner-of-thing` · Selection/state |
| <code>.</code> | Meow bounds of thing | <span class="emacs-key"><code>.</code></span> | `meow-bounds-of-thing` · Selection/state |
| <code>[</code> | Meow beginning of thing | <span class="emacs-key"><code>[</code></span> | `meow-beginning-of-thing` · Selection/state |
| <code>]</code> | Meow end of thing | <span class="emacs-key"><code>]</code></span> | `meow-end-of-thing` · Selection/state |
| <code>a</code> | Meow append | <span class="emacs-key"><code>a</code></span> | `meow-append` · Insert mode |
| <code>A</code> | Meow open below | <span class="emacs-key"><code>A</code></span> | `meow-open-below` · Selection/state |
| <code>b</code> | Meow back word | <span class="emacs-key"><code>b</code></span> | `meow-back-word` · Current buffer |
| <code>B</code> | Meow back symbol | <span class="emacs-key"><code>B</code></span> | `meow-back-symbol` · Current buffer |
| <code>c</code> | Meow change | <span class="emacs-key"><code>c</code></span> | `meow-change` · Selection/state |
| <code>d</code> | Meow delete | <span class="emacs-key"><code>d</code></span> | `meow-delete` · Delete text |
| <code>D</code> | Meow backward delete | <span class="emacs-key"><code>D</code></span> | `meow-backward-delete` · Delete text |
| <code>e</code> | Meow next word | <span class="emacs-key"><code>e</code></span> | `meow-next-word` · Selection/state |
| <code>E</code> | Meow next symbol | <span class="emacs-key"><code>E</code></span> | `meow-next-symbol` · Selection/state |
| <code>f</code> | Meow find | <span class="emacs-key"><code>f</code></span> | `meow-find` · Selection/state |
| <code>g</code> | Meow cancel selection | <span class="emacs-key"><code>g</code></span> | `meow-cancel-selection` · Cancel selection |
| <code>G</code> | Meow grab | <span class="emacs-key"><code>G</code></span> | `meow-grab` · Selection/state |
| <code>h</code> | Meow left | <span class="emacs-key"><code>h</code></span> | `meow-left` · Selection/state |
| <code>H</code> | Meow left expand | <span class="emacs-key"><code>H</code></span> | `meow-left-expand` · Selection/state |
| <code>i</code> | Meow insert | <span class="emacs-key"><code>i</code></span> | `meow-insert` · Insert mode |
| <code>I</code> | Meow open above | <span class="emacs-key"><code>I</code></span> | `meow-open-above` · Selection/state |
| <code>j</code> | Meow next | <span class="emacs-key"><code>j</code></span> | `meow-next` · Selection/state |
| <code>J</code> | Meow next expand | <span class="emacs-key"><code>J</code></span> | `meow-next-expand` · Selection/state |
| <code>k</code> | Meow prev | <span class="emacs-key"><code>k</code></span> | `meow-prev` · Selection/state |
| <code>K</code> | Meow prev expand | <span class="emacs-key"><code>K</code></span> | `meow-prev-expand` · Selection/state |
| <code>l</code> | Meow right | <span class="emacs-key"><code>l</code></span> | `meow-right` · Selection/state |
| <code>L</code> | Meow right expand | <span class="emacs-key"><code>L</code></span> | `meow-right-expand` · Selection/state |
| <code>m</code> | Meow join | <span class="emacs-key"><code>m</code></span> | `meow-join` · Selection/state |
| <code>n</code> | Meow search | <span class="emacs-key"><code>n</code></span> | `meow-search` · Selection/state |
| <code>o</code> | Meow block | <span class="emacs-key"><code>o</code></span> | `meow-block` · Selection/state |
| <code>O</code> | Meow to block | <span class="emacs-key"><code>O</code></span> | `meow-to-block` · Selection/state |
| <code>p</code> | Meow yank | <span class="emacs-key"><code>p</code></span> | `meow-yank` · Insert text |
| <code>q</code> | Meow quit | <span class="emacs-key"><code>q</code></span> | `meow-quit` · Current buffer |
| <code>Q</code> | Meow goto line | <span class="emacs-key"><code>Q</code></span> | `meow-goto-line` · Selection/state |
| <code>r</code> | Meow replace | <span class="emacs-key"><code>r</code></span> | `meow-replace` · Selection/state |
| <code>R</code> | Meow swap grab | <span class="emacs-key"><code>R</code></span> | `meow-swap-grab` · Selection/state |
| <code>s</code> | Meow kill | <span class="emacs-key"><code>s</code></span> | `meow-kill` · Kill ring |
| <code>S</code> | Meow delete selection | <span class="emacs-key"><code>S</code></span> | `+meow-delete-selection` · Current buffer |
| <code>t</code> | Meow till | <span class="emacs-key"><code>t</code></span> | `meow-till` · Selection/state |
| <code>u</code> | Meow undo | <span class="emacs-key"><code>u</code></span> | `meow-undo` · Undo |
| <code>U</code> | Meow undo in selection | <span class="emacs-key"><code>U</code></span> | `meow-undo-in-selection` · Undo |
| <code>v</code> | Meow visit | <span class="emacs-key"><code>v</code></span> | `meow-visit` · Selection/state |
| <code>w</code> | Meow mark word | <span class="emacs-key"><code>w</code></span> | `meow-mark-word` · Selection/state |
| <code>W</code> | Meow mark symbol | <span class="emacs-key"><code>W</code></span> | `meow-mark-symbol` · Selection/state |
| <code>x</code> | Meow line | <span class="emacs-key"><code>x</code></span> | `meow-line` · Selection/state |
| <code>X</code> | Meow goto line | <span class="emacs-key"><code>X</code></span> | `meow-goto-line` · Selection/state |
| <code>y</code> | Meow save | <span class="emacs-key"><code>y</code></span> | `meow-save` · Kill ring |
| <code>Y</code> | Meow sync grab | <span class="emacs-key"><code>Y</code></span> | `meow-sync-grab` · Selection/state |
| <code>z</code> | Meow pop selection | <span class="emacs-key"><code>z</code></span> | `meow-pop-selection` · Selection/state |
| <code>'</code> | Repeat | <span class="emacs-key"><code>'</code></span> | `repeat` · Repeat last command |
| <code>=</code> | My toggle bool or inc | <span class="emacs-key"><code>=</code></span> | `+my/toggle-bool-or-inc` · Current buffer |
| <code>+</code> | My toggle bool or dec | <span class="emacs-key"><code>+</code></span> | `+my/toggle-bool-or-dec` · Current buffer |
| <code>SPC</code> | Meow keypad | <span class="emacs-key"><code>SPC</code></span> | `meow-keypad` · Keypad |
