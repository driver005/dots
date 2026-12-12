# Emacs global cheat sheet

Only non-mode-specific bindings: what works in every buffer, from this
config. No org, magit, prog-mode or other mode keys. Meow normal-state
keys live in `KEYMAP.md`. Mode keys live in `KEYMAP.modes.md`.

Verified against the running Emacs 31.1 daemon on 2026-12-12.

## Files and buffers

| Keys | What |
| --- | --- |
| `C-x C-f` | Open file |
| `C-x C-s` | Save buffer (yes, `C-s` is not search here) |
| `C-x C-w` | Save as |
| `C-x s` | Save some buffers |
| `C-x C-c` | Quit Emacs |
| `C-x b` | Switch buffer (`consult-buffer`) |
| `C-x C-b` | Buffer list (`ibuffer`) |
| `C-x k` | Kill buffer |
| `C-x C-r` | Recent files |
| `C-x d` | Dired |
| `C-x C-j` | Dired at current file |
| `C-x C-q` | Toggle read-only |

## Editing

| Keys | What |
| --- | --- |
| `C-k` | Kill to end of line |
| `C-w` | Kill region |
| `M-w` | `easy-kill` region |
| `C-y` | Yank |
| `C-/` | Undo |
| `C-M-_` | Redo (`C-?` also) |
| `C-x u` | `vundo` — visual undo tree |
| `C-x C-;` | Comment/uncomment line |
| `M-;` | Comment dwim |
| `C-x TAB` | Indent region rigidly |
| `C-x h` | Mark whole buffer |
| `C-x SPC` | Rectangle mark mode |
| `C-x C-x` | Exchange point and mark |
| `C-t` | Transpose characters |
| `C-o` | Open line below |
| `C-x C-o` | Delete blank lines |
| `M-\` | Delete horizontal space |
| `M-^` | Join with previous line |
| `C-x C-l` | Downcase region |
| `C-x C-u` | Upcase region |

## Moving and marking

| Keys | What |
| --- | --- |
| `C-a` / `C-e` | Line start / end (`mwim`, smarter than stock) |
| `C-f` / `C-b` | Char forward / back |
| `C-n` / `C-p` | Line down / up |
| `M-f` / `M-b` | Word forward / back |
| `M-a` / `M-e` | Sentence back / forward |
| `C-v` / `M-v` | Page down / up |
| `M-<` / `M->` | Buffer start / end |
| `C-l` | Recenter |
| `M-g g` | Go to line (`consult-goto-line`) |
| `M-g c` | Go to char |
| `M-@` | Mark word |
| `M-h` | Mark paragraph |
| `C-SPC` | Set mark (`smart-region`) |

## Search and replace

| Keys | What |
| --- | --- |
| `C-r` | Incremental search backward |
| `C-M-s` | Regexp search forward |
| `C-M-r` | Regexp search backward |
| `M-s l` | `consult-line` — forward search with preview |
| `M-s .` | Search symbol at point |
| `M-s o` | `occur` — match list; `e` edits it |
| `M-%` | `anzu-query-replace` |
| `C-M-%` | `anzu-query-replace-regexp` |
| `C-c q` | `vr/query-replace` — visual regexp replace |
| `C-c r` | Ripgrep project |
| `C-x p g` | Project regexp search |
| `C-x p r` | Project query-replace-regexp |

Note: forward incremental search is not on `C-s` because `C-s` saves here.
Use `M-s l`, `C-M-s`, or `C-r` for backward.

## Jump and lookup

| Keys | What |
| --- | --- |
| `M-g .` | Definition at point (`xref`) |
| `C-x 4 .` | Definition in other window |
| `M-?` | References |
| `M-,` | Go back |
| `C-M-,` | Go forward |
| `M-g i` | Imenu — symbols in this file |
| `M-g o` | Outline of this buffer |
| `M-g n` / `M-g p` | Next / previous error |
| `` C-x ` `` | Next error |
| `M-.` | `embark-dwim` — not definition |

## Windows and frames

| Keys | What |
| --- | --- |
| `C-x o` | `ace-window` — jump to a window by label |
| `C-x 0` | Delete window |
| `C-x 1` | Only this window |
| `C-x 2` / `C-x 3` | Split below / right |
| `C-x w 2` / `C-x w 3` | Split root below / right |
| `C-x +` | Balance windows |
| `C-x ^` | Enlarge vertically |
| `C-x }` / `C-x {` | Widen / shrink horizontally |
| `C-x -` | Shrink window to fit buffer |
| `C-x w -` | Fit window to buffer |
| `C-x 4 f` | Find file in other window |
| `C-x 4 b` | Switch buffer in other window |
| `C-x 5 2` | New frame |
| `C-x 5 o` | Other frame |

## Projects

| Keys | What |
| --- | --- |
| `C-x p f` | File in project |
| `C-x p g` | Regexp in project |
| `C-x p r` | Replace regexp in project |
| `C-x p p` | Switch project |
| `C-x p d` | Directory in project |
| `C-x p b` | Buffer in project |
| `C-x p c` | Compile |
| `C-x p e` | Eshell in project |
| `C-x p s` | Shell in project |
| `C-x p k` | Kill project buffers |
| `C-x p v` | VC dir |

## Help

| Keys | What |
| --- | --- |
| `C-h k` | What does this key do |
| `C-h f` | Describe function |
| `C-h v` | Describe variable |
| `C-h o` | Describe symbol at point |
| `C-h b` | All bindings in this buffer (`embark-bindings`) |
| `C-h m` | Describe mode |
| `C-h w` | Where is this command bound |
| `C-h a` | Apropos command |
| `C-h l` | Recent keystrokes |
| `C-h .` | Local help at point |
| `C-h e` | Echo messages |
| `C-h i` | Info manuals |
| `C-h r` | Emacs manual |
| `C-h t` | Tutorial |
| `C-h ?` | Help menu |

## Config menus (`C-c`)

These are global, added by this config.

| Keys | What |
| --- | --- |
| `C-c K` | Searchable keybindings for this buffer |
| `C-c C-l` | Reload config |
| `C-c f` | Flymake diagnostics |
| `C-c s` | Ripgrep menu |
| `C-c g` | Translate |
| `C-c m` | Multiple cursors hydra |
| `C-c C-<` | Mark all like this |
| `C-c w` | Window hydra |
| `C-c x` | Quickrun |
| `C-c T` | Themes |
| `C-c k` | Kill ring browser |
| `C-c h` | Minibuffer history |
| `C-c i` | Search Info manuals |
| `C-c ESC g` | Magit file dispatch |
| `C-c ESC x` | Command for current mode |
| `C-c l o` / `C-c l c` | Open / copy link at point |

`C-c A` — AI: `a` agent shell, `A` dashboard, `e` chat, `g` commit
message, `i` improve code, `k` ask about region, `m` model, `o` online
lookup, `O` pick lookup provider, `s` summarize, `t` Tabby menu.

`C-c v` — text: `r f`/`r b` rotate forward/back, `i a` camelCase,
`i l` lowerCamelCase, `i s` snake_case, `i k` kebab-case, `i u`
UPPER_CASE, `i t` Capitalized Words, `i c` cycle style.

`C-c o` — Org: `a` agenda, `b` switch buffer, `x` capture.
`C-c n` — Org-roam: `f` find, `c` capture, `i` insert link, `g` graph,
`u` UI, `l` toggle buffer, `j` daily note.

## Macros and registers

| Keys | What |
| --- | --- |
| `C-x (` | Start keyboard macro |
| `C-x )` | End macro |
| `C-x e` | Call last macro |
| `C-x C-k b` | Bind macro to key |
| `C-x C-k n` | Name macro |
| `C-x r SPC` | Point to register |
| `C-x r j` | Jump to register |
| `C-x r s` | Copy region to register |
| `C-x r i` | Insert register |
| `C-x r t` | String rectangle |
| `C-x r k` / `C-x r y` | Kill / yank rectangle |
| `C-x r m` / `C-x r b` | Set / jump bookmark |

## Shell, eval, misc

| Keys | What |
| --- | --- |
| `M-x` | Run any command |
| `M-:` | Eval expression |
| `C-x C-e` | Eval last sexp |
| `M-!` | Shell command |
| `M-&` | Async shell command |
| `M-=` | Count words in region |
| `M-$` | Spell word |
| `C-x ESC ESC` | Repeat complex command |
| `C-x z` | Repeat last command |
| `C-x C-0` / `C-x C-+` / `C-x C--` | Text scale reset / up / down |

## Regenerate the raw data

```bash
emacsclient --eval '(progn (require (quote cl-lib)) (with-temp-file "/tmp/global.tsv" (cl-labels ((walk (m p d) (map-keymap (lambda (e def) (when (integerp e) (let ((k (concat p (key-description (vector e))))) (cond ((and (keymapp def) (< d 2)) (walk def (concat k " ") (1+ d))) ((commandp def) (insert (format "%s\t%s\n" k def))))))) m))) (walk global-map "" 0))))'
```
