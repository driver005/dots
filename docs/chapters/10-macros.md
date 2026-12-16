# Macros and registers

A macro records keystrokes for replay. A register stores text, a position, a window or rectangle; bookmarks are named jumps you can revisit.

<div class="diagram"><p class="diagram-title">Macro loop</p><div class="flow"><div class="node accent"><code>SPC x SPC (</code><small>record</small></div><span class="arrow">→</span><div class="node"><code>Do edits</code><small>once</small></div><span class="arrow">→</span><div class="node"><code>SPC x SPC )</code><small>end</small></div><span class="arrow">→</span><div class="node"><code>SPC x SPC e</code><small>replay</small></div></div><p class="flow-caption">Bind a macro to a key with SPC x k SPC b. Name it with SPC x k SPC n. Store a position with SPC x SPC r SPC SPC, return with SPC x SPC r SPC j.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Record macro | <code>SPC x SPC (</code> | Starts recording |
| End macro | <code>SPC x SPC )</code> | Saves recording |
| Call macro | <code>SPC x SPC e</code> | Replays last |
| Bind macro to key | <code>SPC x k SPC b</code> | Permanent shortcut |
| Name macro | <code>SPC x k SPC n</code> | Save in command history |
| Save point | <code>SPC x SPC r SPC SPC</code> | Return with <code>SPC x SPC r SPC j</code> |
| Copy / insert register | <code>SPC x SPC r SPC s</code> / <code>SPC x SPC r SPC i</code> | Text storage |
| Rectangle | <code>SPC x SPC r SPC t</code> / <code>SPC x SPC r SPC k</code> / <code>SPC x SPC r SPC y</code> | Column edits |
| Bookmarks | <code>SPC x SPC r SPC m</code> / <code>SPC x SPC r SPC b</code> | Named file jumps |

## How to

1. Record: <code>SPC x SPC (</code>, do a fixed edit, <code>SPC x SPC )</code>.
2. Replay on each line/place: <code>SPC x SPC e</code>.
3. Save your current spot: <code>SPC x SPC r SPC SPC</code>, work elsewhere, <code>SPC x SPC r SPC j</code> returns.
4. Bookmark a file: <code>SPC x SPC r SPC m</code>, reopen with <code>SPC x SPC r SPC b</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC x SPC (</code> | Start macro | <span class="emacs-key"><code>C-x (</code></span> | `kmacro-start-macro` · Macro |
| <code>SPC x SPC )</code> | Stop macro | <span class="emacs-key"><code>C-x )</code></span> | `meow-end-kmacro` · Macro |
| <code>SPC x SPC e</code> | Execute macro | <span class="emacs-key"><code>C-x e</code></span> | `kmacro-end-and-call-macro` · Macro |
| <code>SPC x k SPC b</code> | Bind macro key | <span class="emacs-key"><code>C-x C-k b</code></span> | `kmacro-bind-to-key` · Macro |
| <code>SPC x k SPC n</code> | Name macro | <span class="emacs-key"><code>C-x C-k n</code></span> | `kmacro-name-last-macro` · Macro |
| <code>SPC x SPC r SPC SPC</code> | Register point | <span class="emacs-key"><code>C-x r SPC</code></span> | `point-to-register` · Current buffer |
| <code>SPC x SPC r SPC j</code> | Register jump | <span class="emacs-key"><code>C-x r j</code></span> | `jump-to-register` · Current buffer |
| <code>SPC x SPC r SPC s</code> | Register save | <span class="emacs-key"><code>C-x r s</code></span> | `copy-to-register` · Current buffer |
| <code>SPC x SPC r SPC i</code> | Register insert | <span class="emacs-key"><code>C-x r i</code></span> | `insert-register` · Current buffer |
| <code>SPC x SPC r SPC t</code> | String rectangle | <span class="emacs-key"><code>C-x r t</code></span> | `string-rectangle` · Current buffer |
| <code>SPC x SPC r SPC k</code> | Kill rectangle | <span class="emacs-key"><code>C-x r k</code></span> | `kill-rectangle` · Current buffer |
| <code>SPC x SPC r SPC y</code> | Yank rectangle | <span class="emacs-key"><code>C-x r y</code></span> | `yank-rectangle` · Current buffer |
| <code>SPC x SPC r SPC m</code> | Bookmark mark | <span class="emacs-key"><code>C-x r m</code></span> | `bookmark-set` · Current buffer |
| <code>SPC x SPC r SPC b</code> | Bookmark open | <span class="emacs-key"><code>C-x r b</code></span> | `consult-bookmark` · Vertico |
