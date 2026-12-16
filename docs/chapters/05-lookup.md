# Jump and lookup

xref follows code meaning. `M-g .` asks for a definition, `M-?` lists references, `M-,` walks back. `M-.` is Embark: actions on the thing at point, not definition.

<div class="diagram"><p class="diagram-title">Symbol loop</p><div class="flow"><div class="node accent"><code>Symbol</code><small>under point</small></div><span class="arrow">→</span><div class="node"><code>M-g .</code><small>definition</small></div><span class="arrow">→</span><div class="node"><code>M-?</code><small>references</small></div><span class="arrow">→</span><div class="node"><code>M-,</code><small>back</small></div></div><p class="flow-caption">M-g i lists symbols in this file through Vertico. M-g o lists the outline.</p></div>

## Pick between

| Need | Use | What happens |
| --- | --- | --- |
| Definition | `M-g .` | xref jump or results list |
| Definition other window | `C-x 4 .` | Opens a split |
| References | `M-?` | xref results buffer |
| Symbols in file | `M-g i` | Imenu via Vertico |
| Outline | `M-g o` | consult-outline |
| Next / previous error | `M-g n` / `M-g p` | Jump to diagnostic |
| Next error also | <code>C-x `</code> | Same idea |
| Back / forward | `M-,` / `C-M-,` | xref history |
| Context action | `M-.` | Embark, not definition |
| Look up online | `C-c A o` | Browser |

## How to

1. On a function call: `M-g .` jumps to it. `M-,` returns.
2. Find callers: `M-?`, pick from results, `RET` jumps.
3. See the file outline: `M-g i`, type part of a name, `RET`.
4. Need a different action on the symbol: `M-.` (Embark).

## Reference

| Keys | Command | Opens |
| --- | --- | --- |
| `M-g .` | `xref-find-definitions` | xref results |
| `C-x 4 .` | `xref-find-definitions-other-window` | xref results |
| `M-?` | `xref-find-references` | xref results |
| `M-,` | `xref-go-back` | xref results |
| `C-M-,` | `xref-go-forward` | xref results |
| `M-g i` | `consult-imenu` | Vertico |
| `M-g o` | `consult-outline` | Vertico |
| `M-g n` | `next-error` | Source location |
| `M-g p` | `previous-error` | Source location |
| <code>C-x `</code> | `next-error` | Source location |
| `M-.` | `embark-dwim` | Context action |
| `C-c K` | `key-assist` | Key list buffer |
| `C-c A o` | `+lookup/online-at-point` | Current buffer |
| `C-c A O` | `+lookup/online-select-provider` | Current buffer |
