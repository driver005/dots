# Jump and lookup

Move by code meaning.

| Want | Use |
| --- | --- |
| Definition | `M-g .` |
| Definition in other window | `C-x 4 .` |
| References | `M-?` |
| Back / forward | `M-,` / `C-M-,` |
| Symbols in file | `M-g i` |
| Outline | `M-g o` |
| Next/previous error | `M-g n` / `M-g p` |
| Online lookup | `C-c A o` |
| Context action | `M-.` (embark) |

## Keys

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
