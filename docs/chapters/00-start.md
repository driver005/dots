# Emacs keys on the go

Mobile book for this Centaur + Meow config. Each chapter explains the idea, shows how keys fit together, compares overlapping choices, then keeps the full key list at the bottom.

<div class="diagram"><p class="diagram-title">Three layers</p><div class="flow"><div class="node accent"><code>Keys</code><small>Meow normal, keypad, chords</small></div><span class="arrow">→</span><div class="node"><code>Commands</code><small>find-file, xref, magit</small></div><span class="arrow">→</span><div class="node"><code>UI</code><small>Vertico, Dired, Helpful, xref, Magit</small></div></div><p class="flow-caption">Keys pick commands. Commands open a UI or change a buffer. Choose the UI by the job.</p></div>

<div class="diagram"><p class="diagram-title">Pick the right tool</p><div class="branches"><div class="branch"><p class="branch-label">I know the path or name</p><div class="node accent"><code>C-x C-f</code><small>Vertico prompt</small></div><div class="node"><code>C-x p f</code><small>Project file</small></div><div class="node"><code>C-x C-r</code><small>Recent file</small></div></div><div class="branch"><p class="branch-label">I need the folder or batch work</p><div class="node accent"><code>C-x d</code><small>Dired</small></div><div class="node"><code>C-x C-j</code><small>Dired at current file</small></div></div><div class="branch"><p class="branch-label">I know the text</p><div class="node accent"><code>C-c r</code><small>Ripgrep project</small></div><div class="node"><code>M-s l</code><small>Buffer preview</small></div></div><div class="branch"><p class="branch-label">I know the symbol</p><div class="node accent"><code>M-g i</code><small>Symbols in file</small></div><div class="node"><code>M-g .</code><small>Definition</small></div><div class="node"><code>M-?</code><small>References</small></div></div></div></div>

## How to press keys

| Form | Meaning |
| --- | --- |
| `C-x C-f` | Hold Ctrl, press x, then f |
| `SPC x f` | Keypad: `SPC`, `x` = `C-x`, `f` = `C-f` |
| `SPC x SPC b` | Literal space: `C-x b` |
| `SPC f` | Keypad leader is `C-c`: `C-c f` |
| `M-g .` | Alt+g then `.` |

<div class="diagram"><p class="diagram-title">Keypad translation</p><div class="flow"><div class="node accent"><code>SPC</code><small>keypad</small></div><span class="arrow">→</span><div class="node"><code>x</code><small>start key → C-x</small></div><span class="arrow">→</span><div class="node"><code>f</code><small>letter → C-f</small></div><span class="arrow">→</span><div class="node"><code>C-x C-f</code><small>find-file</small></div><span class="arrow">→</span><div class="node"><code>Vertico</code><small>minibuffer prompt</small></div></div><p class="flow-caption">Keypad start keys: x = C-x, c = C-c, h = C-h. Everything else after SPC is C-c &lt;key&gt;. Insert a literal SPC for keys without Ctrl.</p></div>

## Meow states

<div class="diagram"><p class="diagram-title">State switches</p><div class="flow"><div class="node accent"><code>Normal</code><small>select and edit</small></div><span class="arrow">i →</span><div class="node"><code>Insert</code><small>type text</small></div><span class="arrow">ESC →</span><div class="node"><code>Normal</code><small>back</small></div></div><div class="flow" style="margin-top:8px"><div class="node"><code>Motion</code><small>move without selecting</small></div><span class="arrow">—</span><div class="node"><code>Dired</code><small>h j k l</small></div><span class="arrow">—</span><div class="node"><code>Keypad</code><small>chords without modifiers</small></div></div><p class="flow-caption">Normal selects first. Motion moves only. Keypad types chords with SPC.</p></div>

## When in a prompt

| Key | Use |
| --- | --- |
| `RET` | Enter folder or accept file |
| `C-j` | Accept candidate; folder opens Dired instead |
| `TAB` | Insert candidate into prompt |
| `M-RET` | Accept typed text, not candidate |
| `M-n` / `M-p` | Earlier / later prompt |
| `M-r` | Search prompt history |
| `C-g` | Cancel |

## Try this first

1. `C-x C-f` opens Vertico. Type part of a path. `RET` opens it. `C-j` on a folder opens Dired.
2. From any buffer, `C-x C-j` opens its folder in Dired. `q` closes Dired.
3. Put point on a function and press `M-g .` to jump. `M-,` returns.
4. Press `C-h k`, then a key, to see what it does.
5. Open this book's `Dired` chapter (`l` enters, `h` moves left) and try `l` on a folder line.
