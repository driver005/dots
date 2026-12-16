# Moving and marking

Move point or mark a range.

| Want | Use |
| --- | --- |
| Line start/end | `C-a` / `C-e` |
| Word | `M-f` / `M-b` |
| Buffer start/end | `M-<` / `M->` |
| Go to line | `M-g g` |
| Mark word | `M-@` |
| Mark paragraph | `M-h` |
| Whole buffer | `C-x h` |
| Plain motion | Meow `h` `j` `k` `l` |

## Keys

| Keys | Command | Opens |
| --- | --- | --- |
| `C-a` | `mwim-beginning` | Current buffer |
| `C-e` | `mwim-end` | Current buffer |
| `M-f` | `forward-word` | Current buffer |
| `M-b` | `backward-word` | Current buffer |
| `M-a` | `backward-sentence` | Current buffer |
| `M-e` | `forward-sentence` | Current buffer |
| `C-v` | `scroll-up-command` | Current buffer |
| `M-v` | `scroll-down-command` | Current buffer |
| `M-<` | `beginning-of-buffer` | Current buffer |
| `M->` | `end-of-buffer` | Current buffer |
| `C-l` | `recenter-top-bottom` | Current buffer |
| `M-g g` | `consult-goto-line` | Vertico |
| `M-g c` | `goto-char` | Current buffer |
| `M-@` | `mark-word` | Current buffer |
| `M-h` | `mark-paragraph` | Current buffer |
