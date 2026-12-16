# Help

Emacs documents itself. Ask about a key, a command, a variable or the symbol under point. Helpful buffers have links: `RET` follows, `l` goes back.

<div class="diagram"><p class="diagram-title">Ask the right help question</p><div class="branches"><div class="branch"><p class="branch-label">what does this key do?</p><div class="node"><code>SPC h SPC k</code><small>helpful-key</small></div></div><div class="branch"><p class="branch-label">what does this function do?</p><div class="node"><code>SPC h SPC f</code><small>helpful-callable</small></div></div><div class="branch"><p class="branch-label">what does this variable hold?</p><div class="node"><code>SPC h SPC v</code><small>helpful-variable</small></div></div><div class="branch"><p class="branch-label">what is this symbol?</p><div class="node"><code>SPC h SPC o</code><small>helpful-symbol</small></div></div><div class="branch"><p class="branch-label">what is bound here?</p><div class="node"><code>SPC h SPC b</code><small>embark-bindings</small></div><div class="node"><code>SPC c SPC K</code><small>searchable keys</small></div></div></div><p class="flow-caption">SPC h SPC a searches commands by name. SPC h SPC w says where a command is bound. SPC h SPC t starts the tutorial.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| This key | <code>SPC h SPC k</code> | Then press the key |
| Function or command | <code>SPC h SPC f</code> | Doc, source, callers |
| Variable | <code>SPC h SPC v</code> | Value and docs |
| Symbol at point | <code>SPC h SPC o</code> | No typing |
| Bindings in this buffer | <code>SPC h SPC b</code> | Embark bindings list |
| Searchable keys | <code>SPC c SPC K</code> | Local key search |
| Commands by name | <code>SPC h SPC a</code> | Apropos |
| Where is command bound | <code>SPC h SPC w</code> | where-is |
| Last keys | <code>SPC h SPC l</code> | Lossage |
| Mode docs | <code>SPC h SPC m</code> | Describe mode |
| Tutorial | <code>SPC h SPC t</code> | Built-in |

## How to

1. Unknown key: <code>SPC h SPC k</code>, then press it.
2. Unknown command name: <code>SPC h SPC a</code>, type part of name.
3. Symbol under cursor: <code>SPC h SPC o</code>, then follow links with `RET`.
4. Go back in Help: `l` or <code>SPC c b</code>.

## Reference

| Meow | Mnemonic | Emacs | Does |
| --- | --- | --- | --- |
| <code>SPC h SPC k</code> | Help key | <span class="emacs-key"><code>C-h k</code></span> | `helpful-key` · Helpful buffer |
| <code>SPC h SPC f</code> | Help function | <span class="emacs-key"><code>C-h f</code></span> | `helpful-callable` · Helpful buffer |
| <code>SPC h SPC v</code> | Help variable | <span class="emacs-key"><code>C-h v</code></span> | `helpful-variable` · Helpful buffer |
| <code>SPC h SPC o</code> | Help symbol | <span class="emacs-key"><code>C-h o</code></span> | `helpful-symbol` · Helpful buffer |
| <code>SPC h SPC b</code> | Help bindings | <span class="emacs-key"><code>C-h b</code></span> | `embark-bindings` · Embark collect buffer |
| <code>SPC h SPC m</code> | Help mode | <span class="emacs-key"><code>C-h m</code></span> | `describe-mode` · Help/Info buffer |
| <code>SPC h SPC w</code> | Help where | <span class="emacs-key"><code>C-h w</code></span> | `where-is` · Current buffer |
| <code>SPC h SPC a</code> | Help apropos | <span class="emacs-key"><code>C-h a</code></span> | `apropos-command` · Current buffer |
| <code>SPC h SPC l</code> | Help lossage | <span class="emacs-key"><code>C-h l</code></span> | `view-lossage` · Current buffer |
| <code>SPC h SPC .</code> | Help at point | <span class="emacs-key"><code>C-h .</code></span> | `display-local-help` · Current buffer |
| <code>SPC h SPC e</code> | Help echo | <span class="emacs-key"><code>C-h e</code></span> | `view-echo-area-messages` · Current buffer |
| <code>SPC h SPC i</code> | Info manuals | <span class="emacs-key"><code>C-h i</code></span> | `info` · Help/Info buffer |
| <code>SPC h SPC r</code> | Emacs manual | <span class="emacs-key"><code>C-h r</code></span> | `info-emacs-manual` · Current buffer |
| <code>SPC h SPC t</code> | Tutorial | <span class="emacs-key"><code>C-h t</code></span> | `help-with-tutorial` · Help/Info buffer |
| <code>SPC h SPC ?</code> | Help all | <span class="emacs-key"><code>C-h ?</code></span> | `help-for-help` · Help/Info buffer |
| <code>SPC h h</code> | Help all | <span class="emacs-key"><code>C-h C-h</code></span> | `help-for-help` · Help/Info buffer |
