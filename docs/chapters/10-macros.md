# Macros and registers

Record, replay, stash, jump back.

| Want | Use |
| --- | --- |
| Record macro | `C-x (` |
| End macro | `C-x )` |
| Call macro | `C-x e` |
| Bind macro | `C-x C-k b` |
| Save point / jump | `C-x r SPC` / `C-x r j` |
| Copy / insert register | `C-x r s` / `C-x r i` |
| Rectangles | `C-x r t` / `C-x r k` / `C-x r y` |
| Bookmark | `C-x r m` / `C-x r b` |

## Keys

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
