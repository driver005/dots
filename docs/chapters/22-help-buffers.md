# Help buffers

Help and Helpful buffers are clickable docs with a back stack. `RET` follows a link; `l` or `C-c C-b` goes back; `C-c C-f` goes forward. `s` views source; `c` customizes.

<div class="diagram"><p class="diagram-title">Help navigation</p><div class="flow"><div class="node accent"><code>Link</code><small>under point</small></div><span class="arrow">→</span><div class="node"><code>RET</code><small>follow</small></div><span class="arrow">→</span><div class="node"><code>l / C-c C-b</code><small>back</small></div><span class="arrow">→</span><div class="node"><code>C-c C-f</code><small>forward</small></div><span class="arrow">→</span><div class="node"><code>q</code><small>quit</small></div></div><p class="flow-caption">s opens source. c opens customize. i jumps to Info. r removes a hook at point. g reverts the help buffer.</p></div>

## Pick between

| Need | Use | Notes |
| --- | --- | --- |
| Follow link | `RET` | Symbol, source, doc |
| Next / previous button | `TAB` / `S-TAB` | — |
| Back | `l` or `C-c C-b` | Help stack |
| Forward | `C-c C-f` | — |
| View source | `s` | Definition file |
| Customize | `c` | Variables at point |
| Info manual | `i` | Goto info |
| Remove hook at point | `r` | Remove function from hook |
| Quit | `q` | — |

## How to

1. From a help buffer, `RET` follows the link under cursor.
2. Jump back: `l`. Forward again: `C-c C-f`.
3. See source: `s`.
4. Close: `q`.

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `TAB` | `forward-button` | Current buffer |
| `l` | `help-go-back` | Help/Info buffer |
| `C-c C-b` | `help-go-back` | Help/Info buffer |
| `C-c C-f` | `help-go-forward` | Help/Info buffer |
| `s` | `help-view-source` | Help/Info buffer |
| `c` | `help-customize` | Help/Info buffer |
| `i` | `help-goto-info` | Help/Info buffer |
| `r` | `remove-hook-at-point` | Current buffer |
| `g` | `revert-buffer` | Redisplay |
| `q` | `quit-window` | Current buffer |
