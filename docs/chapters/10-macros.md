# Macros and registers

A macro records keystrokes for replay. A register stores text, a position, a window or rectangle; bookmarks are named jumps you can revisit.

<div class="diagram"><p class="diagram-title">Macro loop</p><div class="flow"><div class="node accent"><code>C-x (</code><small>record</small></div><span class="arrow">→</span><div class="node"><code>Do edits</code><small>once</small></div><span class="arrow">→</span><div class="node"><code>C-x )</code><small>end</small></div><span class="arrow">→</span><div class="node"><code>C-x e</code><small>replay</small></div></div><p class="flow-caption">Bind a macro to a key with C-x C-k b. Name it with C-x C-k n. Store a position with C-x r SPC, return with C-x r j.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Record macro | `C-x (` | Starts recording |
| End macro | `C-x )` | Saves recording |
| Call macro | `C-x e` | Replays last |
| Bind macro to key | `C-x C-k b` | Permanent shortcut |
| Name macro | `C-x C-k n` | Save in command history |
| Save point | `C-x r SPC` | Return with `C-x r j` |
| Copy / insert register | `C-x r s` / `C-x r i` | Text storage |
| Rectangle | `C-x r t` / `C-x r k` / `C-x r y` | Column edits |
| Bookmarks | `C-x r m` / `C-x r b` | Named file jumps |

## How to

1. Record: `C-x (`, do a fixed edit, `C-x )`.
2. Replay on each line/place: `C-x e`.
3. Save your current spot: `C-x r SPC`, work elsewhere, `C-x r j` returns.
4. Bookmark a file: `C-x r m`, reopen with `C-x r b`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-x (` | `kmacro-start-macro` | Macro |
| `C-x )` | `meow-end-kmacro` | Macro |
| `C-x e` | `kmacro-end-and-call-macro` | Macro |
| `C-x C-k b` | `kmacro-bind-to-key` | Macro |
| `C-x C-k n` | `kmacro-name-last-macro` | Macro |
| `C-x r SPC` | `point-to-register` | Current buffer |
| `C-x r j` | `jump-to-register` | Current buffer |
| `C-x r s` | `copy-to-register` | Current buffer |
| `C-x r i` | `insert-register` | Current buffer |
| `C-x r t` | `string-rectangle` | Current buffer |
| `C-x r k` | `kill-rectangle` | Current buffer |
| `C-x r y` | `yank-rectangle` | Current buffer |
| `C-x r m` | `bookmark-set` | Current buffer |
| `C-x r b` | `consult-bookmark` | Vertico |
