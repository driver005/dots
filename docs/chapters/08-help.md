# Help

Emacs documents itself. Ask about a key, a command, a variable or the symbol under point. Helpful buffers have links: `RET` follows, `l` goes back.

<div class="diagram"><p class="diagram-title">Ask the right help question</p><div class="branches"><div class="branch"><p class="branch-label">what does this key do?</p><div class="node"><code>C-h k</code><small>helpful-key</small></div></div><div class="branch"><p class="branch-label">what does this function do?</p><div class="node"><code>C-h f</code><small>helpful-callable</small></div></div><div class="branch"><p class="branch-label">what does this variable hold?</p><div class="node"><code>C-h v</code><small>helpful-variable</small></div></div><div class="branch"><p class="branch-label">what is this symbol?</p><div class="node"><code>C-h o</code><small>helpful-symbol</small></div></div><div class="branch"><p class="branch-label">what is bound here?</p><div class="node"><code>C-h b</code><small>embark-bindings</small></div><div class="node"><code>C-c K</code><small>searchable keys</small></div></div></div><p class="flow-caption">C-h a searches commands by name. C-h w says where a command is bound. C-h t starts the tutorial.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| This key | `C-h k` | Then press the key |
| Function or command | `C-h f` | Doc, source, callers |
| Variable | `C-h v` | Value and docs |
| Symbol at point | `C-h o` | No typing |
| Bindings in this buffer | `C-h b` | Embark bindings list |
| Searchable keys | `C-c K` | Local key search |
| Commands by name | `C-h a` | Apropos |
| Where is command bound | `C-h w` | where-is |
| Last keys | `C-h l` | Lossage |
| Mode docs | `C-h m` | Describe mode |
| Tutorial | `C-h t` | Built-in |

## How to

1. Unknown key: `C-h k`, then press it.
2. Unknown command name: `C-h a`, type part of name.
3. Symbol under cursor: `C-h o`, then follow links with `RET`.
4. Go back in Help: `l` or `C-c C-b`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `C-h k` | `helpful-key` | Helpful buffer |
| `C-h f` | `helpful-callable` | Helpful buffer |
| `C-h v` | `helpful-variable` | Helpful buffer |
| `C-h o` | `helpful-symbol` | Helpful buffer |
| `C-h b` | `embark-bindings` | Embark collect buffer |
| `C-h m` | `describe-mode` | Help/Info buffer |
| `C-h w` | `where-is` | Current buffer |
| `C-h a` | `apropos-command` | Current buffer |
| `C-h l` | `view-lossage` | Current buffer |
| `C-h .` | `display-local-help` | Current buffer |
| `C-h e` | `view-echo-area-messages` | Current buffer |
| `C-h i` | `info` | Help/Info buffer |
| `C-h r` | `info-emacs-manual` | Current buffer |
| `C-h t` | `help-with-tutorial` | Help/Info buffer |
| `C-h ?` | `help-for-help` | Help/Info buffer |
| `C-h C-h` | `help-for-help` | Help/Info buffer |
