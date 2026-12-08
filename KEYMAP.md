# Doom keymap cheat sheet

Generated from the live Doom keymaps. `SPC` is the Meow keypad.

## Space = Meow keypad

`SPC` translates plain keys into Ctrl chords, so no modifier is held.
Available in Evil normal, visual and motion states; insert state types a space.
Every Emacs Ctrl binding stays reachable, including mode-local ones.

| Typed | Becomes | Example |
| --- | --- | --- |
| `SPC x f` | `C-x C-f` | find-file |
| `SPC x s` | `C-x C-s` | save-buffer |
| `SPC x w` | `C-x C-w` | write-file |
| `SPC x 4 f` | `C-x 4 f` | find-file-other-window |
| `SPC x SPC b` | `C-x b` | switch buffer (literal `SPC`) |
| `SPC x SPC p` | `C-x p` | project map |
| `SPC x SPC r t` | `C-x r t` | string-rectangle |
| `SPC h k` | `C-h k` | describe key |
| `SPC c c` | `C-c C-c` | mode's `C-c` command |

Rules:

- First key `x` / `h` / `c` selects `C-x` / `C-h` / `C-c`; any other first key
  dispatches through the `C-c` leader map.
- Keys after the prefix get Ctrl.
- `SPC` inside keypad toggles literal mode for the rest of the sequence, which
  is how you reach plain-key chords such as `C-x b`.
- If the Ctrl chord is undefined, the unmodified key is used (fallback).
- `ESC` / `C-g` aborts; `DEL` undoes one translated key.

Implemented in `emacs/doom/+keys.el` with the `meow` package.

## Insert-state Ctrl keys (Vim/Neovim)

| Key | Command | Notes |
| --- | --- | --- |
| `C-w` | `evil-delete-backward-word` | Delete word before cursor |
| `C-u` | `evil-delete-back-to-indentation` | Delete to line start / indent |
| `C-a` | `evil-paste-last-insertion` | Insert previously inserted text |
| `C-e` | `evil-copy-from-below` | Insert char from line below |
| `C-y` | `evil-copy-from-above` | Insert char from line above |
| `C-r` | `evil-paste-from-register` | Insert from register |
| `C-o` | `evil-execute-in-normal-state` | One normal-mode command |
| `C-t` / `C-d` | `evil-shift-right-line` / `evil-shift-left-line` | Indent / de-indent |
| `C-n` / `C-p` | `evil-complete-next` / `evil-complete-previous` | Completion |
| `C-v` / `C-q` | `evil-quoted-insert` | Insert literal |
| `C-s` | `+save-buffer-and-normal-state` | Save and return to normal state |

## Flat keys

| Key | Command | Notes |
| --- | --- | --- |
| `C-s` | `save-buffer` | Normal-state save |
| `C-c q` | `vr/query-replace` | Visual regexp replace |
| `M-e` | `+corfu-popupinfo-echo` | Corfu candidate docs |
| `g =` | `+my/toggle-bool-or-inc` | Toggle boolean / increment |
| `g -` | `+my/toggle-bool-or-dec` | Toggle boolean / decrement |
| `C-c C-g` | `magit-gptcommit-commit-accept` | Accept AI commit in commit buffer |

## Retired keys

Doom's leader menus were removed when `SPC` became the keypad. These commands
remain available through `M-x`:

| Command | What it did |
| --- | --- |
| `+treemacs-toggle-or-select` | Open / focus / close Treemacs |
| `treemacs-find-file` | Find file in Treemacs |
| `+project-replace` | Literal project query-replace |
| `agent-shell`, `ellama-chat`, `tabby-menu` | AI commands |
| `refactor` and friends | Eglot refactorings |
| `restclient-http-send-current` | Send REST request |
| `rainbow-delimiters-mode`, `rainbow-mode`, `symbol-overlay-mode`, `focus-mode` | Toggles |
| `magit-gptcommit-generate` | Generate AI commit |

Magit, Dired, help and other special buffers keep their evil-collection keys
(`j`/`k`, `q`, `RET`, `SPC` scroll where applicable).
