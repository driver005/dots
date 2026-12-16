# Emacs keys on the go

Mobile book for this Centaur + Meow config. Keys are written the Meow way. Read the idea, check the diagram, pick between options, try the steps, then clear the quiz and key run to unlock the next chapter.

<div class="diagram"><p class="diagram-title">Three layers</p><div class="flow"><div class="node accent"><code>Keys</code><small>SPC x f, s, l</small></div><span class="arrow">→</span><div class="node"><code>Commands</code><small>find-file, xref, magit</small></div><span class="arrow">→</span><div class="node"><code>UI</code><small>Vertico, Dired, Helpful, xref, Magit</small></div></div><p class="flow-caption">Keys pick commands. Commands open a UI or change a buffer. Choose the UI by the job.</p></div>

<div class="diagram"><p class="diagram-title">Pick the right tool</p><div class="branches"><div class="branch"><p class="branch-label">I know the path or name</p><div class="node accent"><code>SPC x f</code><small>Vertico prompt</small></div><div class="node"><code>SPC x SPC p SPC f</code><small>Project file</small></div><div class="node"><code>SPC x r</code><small>Recent file</small></div></div><div class="branch"><p class="branch-label">I need the folder or batch work</p><div class="node accent"><code>SPC x SPC d</code><small>Dired</small></div><div class="node"><code>SPC x j</code><small>Dired at current file</small></div></div><div class="branch"><p class="branch-label">I know the text</p><div class="node accent"><code>SPC c SPC r</code><small>Ripgrep project</small></div><div class="node"><code>SPC m s SPC l</code><small>Buffer preview</small></div></div><div class="branch"><p class="branch-label">I know the symbol</p><div class="node accent"><code>SPC m g SPC i</code><small>Symbols in file</small></div><div class="node"><code>SPC m g SPC .</code><small>Definition</small></div><div class="node"><code>SPC m ?</code><small>References</small></div></div></div></div>

## How keys are written

| Form | Meaning |
| --- | --- |
| `SPC x f` | Keypad: `SPC` opens keypad, `x` starts `C-x`, `f` means `C-f` |
| `SPC x SPC b` | Literal `SPC` before a key: sends `C-x b` |
| `s`, `l`, `RET` | Press directly in Meow normal or motion |
| `SPC h SPC k` | Help for a key: keypad form of the Help prefix |
| `C-j`, `C-g` | A few direct chords keypad cannot type stay with Ctrl |

The gray Emacs column in each reference keeps the original chord. Mnemonic phrases give you words to remember the key.

<div class="diagram"><p class="diagram-title">Keypad translation</p><div class="flow"><div class="node accent"><code>SPC</code><small>keypad</small></div><span class="arrow">→</span><div class="node"><code>x</code><small>start key: C-x</small></div><span class="arrow">→</span><div class="node"><code>f</code><small>letter: C-f</small></div><span class="arrow">→</span><div class="node"><code>SPC x f</code><small>find-file</small></div><span class="arrow">→</span><div class="node"><code>Vertico</code><small>minibuffer prompt</small></div></div><p class="flow-caption">Start keys: x = C-x, c = C-c, h = C-h. Everything else after SPC is C-c plus that key. Insert literal SPC for keys without Ctrl.</p></div>

## Meow states

<div class="diagram"><p class="diagram-title">State switches</p><div class="flow"><div class="node accent"><code>Normal</code><small>select and edit</small></div><span class="arrow">i →</span><div class="node"><code>Insert</code><small>type text</small></div><span class="arrow">ESC →</span><div class="node"><code>Normal</code><small>back</small></div></div><div class="flow" style="margin-top:8px"><div class="node"><code>Motion</code><small>move without selecting</small></div><span class="arrow">—</span><div class="node"><code>Dired</code><small>h j k l</small></div><span class="arrow">—</span><div class="node"><code>Keypad</code><small>chords without modifiers</small></div></div><p class="flow-caption">Normal selects first. Motion moves only. Keypad types chords with SPC.</p></div>

## When in a prompt

| Key | Use |
| --- | --- |
| `RET` | Enter folder or accept file |
| `C-j` | Accept candidate; folder opens Dired instead |
| `TAB` | Insert candidate into prompt |
| `SPC m RET` | Accept typed text, not candidate |
| `SPC m n` / `SPC m p` | Earlier / later prompt |
| `SPC m r` | Search prompt history |
| `C-g` | Cancel |

## Key run

Each chapter ends with a key run. Click the field, type the target keybinding, or tap the keycap on a phone to jump the gap. Every correct keybinding advances the runner; collect all of the page's keybindings to clear the run. Clear the quiz and the run to unlock the next chapter.

## Try this first

1. `SPC x f` opens Vertico. Type part of a path. `RET` opens it. `C-j` on a folder opens Dired.
2. From any buffer, `SPC x j` opens its folder in Dired. `q` closes Dired.
3. Put point on a function and press `SPC m g SPC .` to jump. `SPC m ,` returns.
4. Press `SPC h SPC k`, then a key, to see what it does.
5. Open the Dired chapter (`l` enters, `h` moves left) and try `l` on a folder line.
