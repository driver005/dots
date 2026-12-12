# Mode-specific Emacs cheat sheet

Only keys defined by the major mode itself (or its own minor modes).
Global keys are in `KEYMAP.global.md`; Meow normal/motion keys are in
`KEYMAP.md`. Verified against the running Emacs 31.1 daemon on
2026-12-12.

## Org

| Keys | What |
| --- | --- |
| `TAB` / `S-TAB` | Cycle subtree / whole buffer visibility |
| `M-RET` | New heading at same level |
| `M-S-RET` | New TODO heading |
| `C-c C-t` | Cycle TODO state |
| `C-c C-s` / `C-c C-d` | Schedule / deadline |
| `C-c C-q` | Set tags |
| `C-c C-w` | Refile subtree |
| `C-c C-c` | Context action (recalc table, toggle checkbox, …) |
| `C-c C-o` | Open link at point |
| `C-c C-l` | Insert link |
| `C-c C-e` | Export dispatch |
| `C-c '` | Edit source block / table in dedicated buffer |
| `C-c C-,` | Insert structure template (`#+begin_src`, …) |
| `C-c C-k` | Kill note or show branches |
| `C-c C-r` | Reveal folded text at point |
| `C-c /` | Sparse tree by regexp |
| `C-c \` | Match sparse tree by tags |
| `C-c .` / `C-c !` | Active / inactive timestamp |
| `C-c C-x C-v` | Toggle link previews |
| `C-c C-x C-l` | LaTeX preview |
| `C-c C-x b` | Subtree in indirect buffer |
| `C-c $` | Archive subtree |
| `C-c C-x a` / `C-c C-x A` | Toggle archive tag / archive to sibling |
| `C-c C-x TAB` | Clock in |
| `C-c C-x C-o` | Clock out |
| `C-c C-x C-j` | Jump to clock |
| `C-c C-x C-w` / `C-c C-x C-y` | Cut / paste subtree |
| `C-c C-v t` | Tangle |
| `C-c C-v e` | Execute source block |
| `C-c C-v b` / `C-c C-v s` | Execute buffer / subtree |
| `C-c C-v n` / `C-c C-v p` | Next / previous source block |
| `C-c C-v g` | Goto named source block |
| `C-c \|` | Create/convert table |
| `C-c =` / `C-c +` | Table formula / sum |
| `C-c C-x C-n` / `C-c C-x C-p` | Next / previous link |

## Org agenda

| Keys | What |
| --- | --- |
| `.` | Today |
| `j` | Jump to date |
| `d` / `w` / `y` | Day / week / year view |
| `b` / `f` | Earlier / later |
| `RET` | Visit entry in its buffer |
| `TAB` | Goto entry |
| `SPC` | Show entry and scroll |
| `t` | Cycle TODO |
| `,` | Priority |
| `:` | Tags |
| `C-c C-s` / `C-c C-d` | Schedule / deadline |
| `C-c C-w` | Refile |
| `m` | Mark entry |
| `u` / `U` | Unmark / unmark all |
| `%` / `*` | Mark by regexp / mark all |
| `B` | Bulk action |
| `a` / `$` | Archive |
| `z` | Add note |
| `C-c C-x TAB` / `C-c C-x C-o` | Clock in / out |
| `g` / `r` | Refresh all / refresh |
| `F` | Follow mode |
| `v` | View dispatch |
| `q` | Quit agenda |

## Dired

| Keys | What |
| --- | --- |
| `RET` / `o` | Open file / in other window |
| `^` | Up directory |
| `i` | Insert subdirectory |
| `g` | Revert |
| `m` / `u` / `t` | Mark / unmark / toggle marks |
| `* s` | Mark subdir files |
| `% m` | Mark by regexp |
| `d` / `x` | Flag / delete flagged |
| `C` / `R` / `D` | Copy / rename / delete |
| `+` | Create directory |
| `Z` | Compress |
| `!` / `&` | Shell / async shell on file |
| `C-c C-p` | Writable dired (rename in place) |
| `C-c C-r` | Rsync |
| `w` | Copy filename |
| `j` | Goto file |
| `A` / `Q` | Find regexp / find and replace |
| `s` | Sort |
| `(` / `$` | Hide details / hide subdir |
| `M-$` | Hide all |
| `v` | View |
| `=` | Diff |
| `W` | Browse URL of file |

## Magit

`h` or `?` opens the full transient menu; everything below is the
status buffer.

| Keys | What |
| --- | --- |
| `TAB` | Toggle section |
| `RET` | Visit thing at point |
| `g` / `G` | Refresh / refresh all |
| `s` / `S` | Stage file / stage all modified |
| `u` / `U` | Unstage file / unstage all |
| `c` | Commit |
| `d` | Diff |
| `l` / `L` | Log / log refresh |
| `f` / `F` | Fetch / pull |
| `P` | Push |
| `b` | Branch |
| `m` | Merge |
| `r` | Rebase |
| `z` | Stash |
| `t` | Tag |
| `A` / `a` | Cherry-pick / cherry-apply |
| `X` | Reset |
| `V` | Revert |
| `w` / `W` | Apply patch (`am`) / create patch |
| `!` | Run command |
| `:` | Git command |
| `e` / `E` | Ediff dwim / ediff |
| `y` | Show refs |
| `i` | Gitignore |
| `C-c C-o` | Browse thing at point |
| `C-c C-w` | Copy thing at point |
| `n` / `p` | Next / previous section |
| `M-n` / `M-p` | Next / previous sibling |
| `^` | Section up |
| `1`…`4` | Show sections to level |
| `q` | Bury status buffer |

## Markdown

| Keys | What |
| --- | --- |
| `TAB` | Cycle visibility |
| `C-c C-s b` / `C-c C-s i` | Bold / italic |
| `C-c C-s s` | Strikethrough |
| `C-c C-s l` | Insert link |
| `C-c C-s f` | Footnote |
| `C-c C-s h` | Heading (dwim) |
| `C-c C-s 1`…`6` | Heading level |
| `C-c C-s t` | Table |
| `C-c C-s C` | Code block |
| `C-c C-s q` | Blockquote |
| `C-c C-s p` | Preformatted |
| `C-c C-s [` | Checkbox |
| `C-c C-x C-x` | Toggle checkbox |
| `C-c C-x TAB` | Toggle inline images |
| `C-c C-x l` | Toggle URL hiding |
| `C-c C-c p` / `C-c C-c v` | Preview / export and preview |
| `C-c C-c e` | Export |
| `C-c C-c l` | Live preview mode |
| `C-c C-c r` | Refresh TOC |
| `C-c C-c \|` | Convert region to table |
| `C-c '` | Edit code block |
| `C-c C-o` | Follow link |
| `C-x n s` | Narrow to subtree |

## Emacs Lisp / prog

| Keys | What |
| --- | --- |
| `C-c C-e` | Eval region or buffer |
| `C-c C-b` / `C-c C-f` | Byte-compile buffer / file |
| `C-c C-d` | `helpful-at-point` |
| `M-C-x` | Eval defun |
| `C-x C-e` | Eval last sexp |
| `M-:` | Eval expression |
| `C-c e` | Macrostep expand |
| `C-M-q` | Indent sexp (`prog-indent-sexp`) |
| `M-q` | Fill and reindent defun |

Eglot adds no own keys: it reuses global `M-g .`, `M-?`, and `C-c f`
(Flymake). `M-x eglot-rename` for renames.

## Git commit message (Magit)

| Keys | What |
| --- | --- |
| `C-c C-g` | Accept AI commit message (`magit-gptcommit`) |
| `C-c C-a` | Ack trailer |
| `C-c C-s` | Signoff |
| `C-c C-t` | Test trailer |
| `C-c C-r` | Reviewed-by |
| `C-c C-o` | CC trailer |
| `C-c C-p` | Reported-by |
| `C-c TAB` | Insert trailer |
| `M-n` / `M-p` | Next / previous message from history |

## Help buffers

| Keys | What |
| --- | --- |
| `TAB` / `S-TAB` | Next / previous button |
| `RET` | Follow link |
| `l` / `C-c C-b` | Back |
| `C-c C-f` | Forward |
| `s` | View source |
| `c` | Customize |
| `i` | Goto Info |
| `r` | Remove hook at point |
| `g` | Revert |
| `q` | Quit |

## Info

| Keys | What |
| --- | --- |
| `RET` | Follow node |
| `TAB` / `M-TAB` | Next / previous reference |
| `n` / `p` | Next / previous node |
| `u` | Up |
| `l` / `r` | History back / forward |
| `m` | Menu |
| `g` | Goto node |
| `i` | Index |
| `s` | Search |
| `T` | Table of contents |
| `<` / `>` | Top / final node |
| `[` / `]` | Backward / forward node |
| `q` | Quit |

## Comint (shells, REPL, agent-shell)

| Keys | What |
| --- | --- |
| `RET` | Send input |
| `C-c C-c` | Interrupt subjob / send Ctrl-C |
| `C-c C-z` | Stop subjob |
| `C-c C-\` | Quit subjob |
| `C-c C-d` | Send EOF |
| `C-c C-u` | Kill current input |
| `C-c C-r` | Show output start |
| `C-c C-e` | Show maximum output |
| `C-c C-o` | Delete output |
| `C-c C-p` / `C-c C-n` | Previous / next prompt |
| `M-p` / `M-n` | Previous / next input from history |
| `C-c .` | Insert previous argument |
| `C-c C-l` | List input ring |
