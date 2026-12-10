# Centaur Emacs keymap

Generated from the live keymaps. `SPC` is Meow's keypad.

## Notation

| Notation | Meaning |
| --- | --- |
| `C-x` | hold Ctrl and press x |
| `M-x` | hold Alt (or Option) and press x; `ESC x` also works |
| `S-x` | hold Shift |
| `C-M-x` | Ctrl+Alt+x |
| `C-x C-f` | press `C-x`, release, then `C-f` |
| `SPC` | the space bar (Meow keypad in normal/motion) |

## Essentials

| Key | Command | Notes |
| --- | --- | --- |
| `C-x C-f` | `find-file` | open file |
| `C-x C-s` | `save-buffer` | save (also `C-s` in this config) |
| `C-x b` | `switch-to-buffer` | switch buffer |
| `C-x k` | `kill-buffer` | close buffer |
| `C-x C-c` | `save-buffers-kill-emacs` | quit |
| `C-x 2` / `C-x 3` | split window | horizontal / vertical |
| `C-x o` | `other-window` | other window |
| `C-g` | `keyboard-quit` | cancel |
| `C-h k` | `describe-key` | what does a key do |
| `C-h b` | `describe-bindings` | all keys in this buffer |
| `C-c K` | `key-assist` | searchable keybinding menu |
| `SPC` | Meow keypad | Ctrl chords without modifiers |

## Space keypad (Meow)

| Typed | Becomes |
| --- | --- |
| `SPC x f` | `C-x C-f` |
| `SPC x s` | `C-x C-s` |
| `SPC x SPC b` | `C-x b` |
| `SPC c c` | `C-c C-c` |
| `SPC h k` | `C-h k` |

Inside keypad, `SPC` toggles literal mode; undefined Ctrl chords
fall back to the unmodified key; `ESC`/`C-g` abort.

## Flat keys

| Key | Command |
| --- | --- |
| `C-s` | `save-buffer` |
| `C-c q` | `vr/query-replace` |
| `M-e` | `+corfu-popupinfo-echo` |
| `C-c C-g` | `magit-gptcommit-commit-accept` |
| `C-c A` | AI prefix |
| `C-c v` | rotate/inflect submenus |

Mode maps (Magit, Org, Dired, Corfu, minibuffer) are generated
below; run `C-c K` for the live list of the current buffer.

## Your prefixes

### AI prefix `C-c A`

| Key | Command | Description |
| --- | --- | --- |
| `O` | `+lookup/online-select-provider` | Look up the symbol at point, prompting for the provider. |
| `o` | `+lookup/online-at-point` | Look up the symbol at point online. |
| `g` | `magit-gptcommit-generate` |  |
| `t` | `tabby-menu` | Transient menu for the most common tabby.el commands. |
| `k` | `ellama-ask-about` | Ask ellama about selected region or current buffer. |
| `s` | `ellama-summarize` | Summarize selected region or current buffer. |
| `i` | `ellama-code-improve` | Change selected code or code in current buffer according to provided CHANGE. |
| `m` | `ellama-select-model` |  |
| `e` | `ellama-chat` | Send PROMPT to ellama chat with conversation history. |
| `A` | `agent-shell-dashboard` | Open (creating if needed) the agent-shell dashboard. |
| `a` | `agent-shell` | Start or reuse an existing agent shell. |

### Variants `C-c v`

| Key | Command | Description |
| --- | --- | --- |
| `i` | *prefix* | opens `i…` |
| `r` | *prefix* | opens `r…` |

#### Variants `C-c v` i prefix

| Key | Command | Description |
| --- | --- | --- |
| `t` | `string-inflection-capitalize` |  |
| `u` | `string-inflection-upcase` | FOO_BAR format |
| `k` | `string-inflection-kebab-case` | foo-bar format |
| `s` | `string-inflection-underscore` |  |
| `l` | `string-inflection-lower-camelcase` |  |
| `a` | `string-inflection-camelcase` |  |
| `c` | `string-inflection-cycle` |  |

#### Variants `C-c v` r prefix

| Key | Command | Description |
| --- | --- | --- |
| `b` | `rotate-text-backward` | Rotate the text at point backwards. If there is nothing to rotate at point and DEFAULT-STRING is non-nil, |
| `f` | `rotate-text` | Rotate the text at point. If there is nothing to rotate at point and DEFAULT-STRING is non-nil, |


## Centaur prefixes

### Centaur `C-c`

| Key | Command | Description |
| --- | --- | --- |
| `<right>` | `winner-redo` | Cancel the current sequence of `winner-undo' commands. |
| `<left>` | `winner-undo` | Switch back to an earlier window configuration saved by Winner mode. |
| `s` | `rg-menu` | Show menu buffer for rg commands. |
| `K` | `key-assist` | Prompt to eval a locally relevant function, with hints and keybindings. |
| `v` | *prefix* | opens `v…` |
| `A` | *prefix* | opens `A…` |
| `q` | `vr/query-replace` | Use `vr/query-replace' like you would use `query-replace-regexp'. |
| `?` | `meow-cheatsheet` |  |
| `0` | `meow-digit-argument` |  |
| `9` | `meow-digit-argument` |  |
| `8` | `meow-digit-argument` |  |
| `7` | `meow-digit-argument` |  |
| `6` | `meow-digit-argument` |  |
| `5` | `meow-digit-argument` |  |
| `4` | `meow-digit-argument` |  |
| `3` | `meow-digit-argument` |  |
| `2` | `meow-digit-argument` |  |
| `1` | `meow-digit-argument` |  |
| `x` | `quickrun` | Run commands quickly for current buffer. |
| `a` | *prefix* | opens `a…` |
| `C-r` | `reveal-in-folder` | Reveal buffer/path depends on cursor condition. |
| `/` | `meow-keypad-describe-key` | Describe key via KEYPAD input. |
| `D` | `docker` |  |
| `u` | `gt-use-text-utility` | Handle the texts with the utilities. |
| `G` | `gt-translate-prompt` | Translate with prompt using the multiple dictionaries. |
| `g` | `gt-translate` | Translate using `gt-default-translator'. |
| `d` | *prefix* | opens `d…` |
| `n` | *prefix* | opens `n…` |
| `o` | *prefix* | opens `o…` |
| `w` | `ace-window-hydra/body` | Call the body in the "ace-window-hydra" hydra. |
| `f` | `flymake-show-buffer-diagnostics` | Show listing of Flymake diagnostics for current buffer. |
| `c` | *prefix* | opens `c…` |
| `T` | `consult-theme` | Disable current themes and enable THEME from `consult-themes'. |
| `r` | `consult-ripgrep` | Search with `rg' for files in DIR with INITIAL input. |
| `i` | `consult-info` | Full text search through info MANUALS. |
| `k` | `browse-kill-ring` | Display items in the `kill-ring' in another buffer. |
| `h` | `consult-history` | Insert string from HISTORY of current buffer. |
| `ESC` | *prefix* | opens `ESC…` |
| `C-<` | `mc/mark-all-like-this` | Find and mark all the parts of the buffer matching the currently active region |
| `m` | `multiple-cursors-hydra/body` | Call the body in the "multiple-cursors-hydra" hydra. |
| `l` | *prefix* | opens `l…` |
| `C-z` | *prefix* | opens `C-z…` |
| `C-l` | `reload-init-file` | Reload Emacs configurations. |
| `^` | *prefix* | opens `^…` |

### `C-x`

| Key | Command | Description |
| --- | --- | --- |
| `C-@` | `pop-global-mark` | Pop off global mark ring and jump to the top location. |
| `C-b` | `ibuffer` | Begin using Ibuffer to edit a list of buffers. |
| `C-c` | `save-buffers-kill-terminal` | Offer to save each buffer, then kill the current connection. |
| `C-d` | `consult-dir` | Choose a directory and act on it. |
| `C-e` | `eval-last-sexp` | Evaluate sexp before point; print value in the echo area. |
| `C-f` | `find-file` | Edit file FILENAME. |
| `TAB` | `indent-rigidly` | Indent all lines starting in the region. |
| `C-j` | `dired-jump` | Jump to Dired buffer corresponding to current buffer. |
| `C-k` | *prefix* | opens `C-k…` |
| `C-l` | `downcase-region` | Convert the region to lower case.  In programs, wants two arguments. |
| `RET` | *prefix* | opens `RET…` |
| `C-n` | `set-goal-column` | Set the current horizontal position as a goal column. |
| `C-o` | `delete-blank-lines` | On blank line, delete all surrounding blank lines, leaving just one. |
| `C-p` | `mark-page` | Put mark at end of page, point at beginning. |
| `C-q` | `read-only-mode` | Change whether the current buffer is read-only. |
| `C-r` | `consult-recent-file` | Show a dialog to open a recent file. |
| `C-s` | `save-buffer` | Save current buffer in visited file if modified. |
| `C-t` | `transpose-lines` | Exchange current line and previous line, leaving point after both. |
| `C-u` | `upcase-region` | Convert the region to upper case.  In programs, wants two arguments. |
| `C-v` | `find-alternate-file` | Find file FILENAME, select its buffer, kill previous buffer. |
| `C-w` | `write-file` | Write current buffer into file FILENAME. |
| `C-x` | `exchange-point-and-mark` | Put the mark where point is now, and point where the mark is now. |
| `C-z` | `suspend-frame` | Do whatever is right to suspend the current frame. |
| `ESC` | *prefix* | opens `ESC…` |
| `SPC` | `rectangle-mark-mode` | Toggle the region as rectangular. |
| `#` | `server-edit` | Switch to next server editing buffer; say "Done" for current buffer. |
| `$` | `set-selective-display` | Set `selective-display' to ARG; clear it if no arg. |
| `'` | `expand-abbrev` | Expand the abbrev before point, if there is an abbrev there. |
| `(` | `kmacro-start-macro` | Record subsequent keyboard input, defining a keyboard macro. |
| `)` | `meow-end-kmacro` | Finish defining a keyboard macro. |
| `*` | `calc-dispatch` | Invoke the GNU Emacs Calculator.  See \[calc-dispatch-help] for details. |
| `+` | `balance-windows` | Balance the sizes of windows shown on the selected frame. |
| `-` | `shrink-window-if-larger-than-buffer` | Shrink height of WINDOW if its buffer doesn't need so many lines. |
| `.` | `set-fill-prefix` | Set the fill prefix to the current line up to point. |
| `0` | `delete-window` | Delete specified WINDOW. |
| `1` | `delete-other-windows` | Make WINDOW fill its frame. |
| `2` | `split-window-below` | Split WINDOW-TO-SPLIT into two windows, one above the other. |
| `3` | `split-window-right` | Split WINDOW-TO-SPLIT into two side-by-side windows. |
| `4` | *prefix* | opens `4…` |
| `5` | *prefix* | opens `5…` |
| `6` | *prefix* | opens `6…` |
| `8` | *prefix* | opens `8…` |
| `;` | `comment-set-column` | Set the comment column based on point. |
| `<` | `scroll-left` | Scroll selected window display ARG columns left. |
| `=` | `what-cursor-position` | Print info on cursor position (on screen and within buffer). |
| `>` | `scroll-right` | Scroll selected window display ARG columns right. |
| `J` | `newsticker-show-news` | Start reading news.  You may want to bind this to a key. |
| `K` | `delete-this-file` | Delete the current file, and kill the buffer. |
| `O` | `other-window-backward` | Select another window in the reverse cyclic ordering of windows. |
| `[` | `backward-page` | Move backward to page boundary.  With arg, repeat, or go fwd if negative. |
| `\` | `activate-transient-input-method` | Select and enable a transient input method for the current buffer. |
| `]` | `forward-page` | Move forward to page boundary.  With arg, repeat, or go back if negative. |
| `^` | `enlarge-window` | Make the selected window DELTA lines taller. |
| `_` | `split-window-vertically-instead` | Kill other windows and split the current window is on left half of the frame. |
| ``` | `next-error` | Visit next `next-error' message and corresponding source code. |
| `a` | *prefix* | opens `a…` |
| `b` | `consult-buffer` | Enhanced `switch-to-buffer' command with support for virtual buffers. |
| `d` | `dired` | "Edit" directory DIRNAME--delete, rename, print, etc. some files in it. |
| `e` | `kmacro-end-and-call-macro` | Call last keyboard macro, ending it first if currently being defined. |
| `f` | `set-fill-column` | Set `fill-column' to specified argument. |
| `g` | `magit-status` | Show the status of the current Git repository in a buffer. |
| `h` | `mark-whole-buffer` | Put point at beginning and mark at end of buffer. |
| `i` | `insert-file` | Insert contents of file FILENAME into buffer after point. |
| `j` | `elfeed` | Enter Elfeed via `elfeed-entry-point'. |
| `k` | `kill-buffer` | Kill the buffer specified by BUFFER-OR-NAME. |
| `l` | `count-lines-page` | Report number of lines on current page, and how many are before or after point. |
| `m` | `ghostel` | Start a new Ghostel terminal.  If the buffer already exists, switch to it. |
| `n` | *prefix* | opens `n…` |
| `o` | `ace-window` | Select another window in cyclic ordering of windows. |
| `p` | *prefix* | opens `p…` |
| `q` | `kbd-macro-query` | Query user during kbd macro execution. |
| `r` | *prefix* | opens `r…` |
| `s` | `save-some-buffers` | Save some modified file-visiting buffers.  Asks user about each one. |
| `t` | *prefix* | opens `t…` |
| `u` | `vundo` | Display visual undo for the current buffer. |
| `v` | *prefix* | opens `v…` |
| `w` | *prefix* | opens `w…` |
| `x` | *prefix* | opens `x…` |
| `z` | `repeat` | Repeat most recently executed command. |
| `{` | `shrink-window-horizontally` | Make selected window DELTA columns narrower. |
| `|` | `split-window-horizontally-instead` | Kill other windows and split the current window is on the top half of the frame. |
| `}` | `enlarge-window-horizontally` | Make selected window DELTA columns wider. |
| `DEL` | `backward-kill-sentence` | Kill back from point to start of sentence. |
| `C-0` | `text-scale-adjust` | Adjust the font size in the current buffer by INC steps. |
| `C-=` | `text-scale-adjust` | Adjust the font size in the current buffer by INC steps. |
| `C--` | `text-scale-adjust` | Adjust the font size in the current buffer by INC steps. |
| `C-+` | `text-scale-adjust` | Adjust the font size in the current buffer by INC steps. |
| `C-;` | `comment-line` | Comment or uncomment current line and leave point after it. |
| `C-SPC` | `pop-global-mark` | Pop off global mark ring and jump to the top location. |
| `C-<left>` | `previous-buffer` | In selected window switch to ARGth previous buffer. |
| `<left>` | `previous-buffer` | In selected window switch to ARGth previous buffer. |
| `C-<right>` | `next-buffer` | In selected window switch to ARGth next buffer. |
| `<right>` | `next-buffer` | In selected window switch to ARGth next buffer. |

### Help `C-h`

| Key | Command | Description |
| --- | --- | --- |
| `z` | `popper-toggle` | Toggle visibility of the last opened popup window. |
| `ESC` | *prefix* | opens `ESC…` |
| `C-;` | `iedit-mode-toggle-on-function` | Toggle Iedit mode on current function. |
| `q` | `help-quit` | Just exit from the Help command's command loop. |
| `x` | `helpful-command` | Display the full documentation of COMMAND (a symbol). |
| `w` | `where-is` | Print message listing key sequences that invoke the command DEFINITION. |
| `v` | `helpful-variable` | Display the full documentation of VARIABLE (a symbol). |
| `t` | `help-with-tutorial` | Select the Emacs learn-by-doing tutorial. |
| `s` | `describe-syntax` | Describe the syntax specifications in the syntax table of BUFFER. |
| `R` | `info-display-manual` | Display an Info buffer displaying MANUAL. |
| `r` | `info-emacs-manual` | Display the Emacs manual in Info mode. |
| `P` | `describe-package` | Display the full documentation of PACKAGE (a symbol). |
| `p` | `finder-by-keyword` | Find packages matching a given keyword. |
| `n` | `view-emacs-news` | Display info on recent changes to Emacs. |
| `o` | `helpful-symbol` | Display the full documentation of SYMBOL. |
| `m` | `describe-mode` | Display documentation of current major mode and minor modes. |
| `l` | `view-lossage` | Display last few input keystrokes and the commands run. |
| `k` | `helpful-key` | Display documentation of the function invoked by KEY-LIST. |
| `4` | *prefix* | opens `4…` |
| `i` | `info` | Enter Info, the documentation browser. |
| `u` | `apropos-user-option` | Show user options that match PATTERN. |
| `h` | `view-hello-file` | Display the HELLO file, which lists many languages and characters. |
| `g` | `describe-gnu-project` | Browse online information on the GNU project. |
| `f` | `helpful-callable` | Display the full documentation of FUNCTION (a symbol). |
| `e` | `view-echo-area-messages` | View the log of recent echo-area messages: the `*Messages*' buffer. |
| `d` | `apropos-documentation` | Show symbols whose documentation contains matches for PATTERN. |
| `c` | `describe-key-briefly` | Print the name of the functions KEY-LIST invokes. |
| `b` | `embark-bindings` | Display a buffer showing a list of all defined keys, and their definitions. |
| `a` | `apropos-command` | Show commands (interactively callable functions) that match PATTERN. |
| `S` | `info-lookup-symbol` | Look up and display documentation of SYMBOL in the relevant Info manual. |
| `L` | `describe-language-environment` | Describe how Emacs supports language environment LANGUAGE-NAME. |
| `K` | `Info-goto-emacs-key-command-node` | Go to the node in the Emacs manual which describes the command bound to KEY. |
| `I` | `describe-input-method` | Describe input method INPUT-METHOD. |
| `F` | `Info-goto-emacs-command-node` | Go to the Info node in the Emacs manual for command COMMAND. |
| `C` | `describe-coding-system` | Display information about CODING-SYSTEM. |
| `C-\` | `describe-input-method` | Describe input method INPUT-METHOD. |
| `C-w` | `describe-no-warranty` | Display info on all the kinds of warranty Emacs does NOT have. |
| `C-t` | `view-emacs-todo` | Display the Emacs TODO list. |
| `C-s` | `search-forward-help-for-help` | Search forward in the `help-for-help' window. |
| `C-q` | `help-quick-toggle` | Toggle display of a window showing popular commands and their bindings. |
| `C-p` | `view-emacs-problems` | Display info on known problems with Emacs and possible workarounds. |
| `C-o` | `describe-distribution` | Display info on how to obtain the latest version of GNU Emacs. |
| `C-n` | `view-emacs-news` | Display info on recent changes to Emacs. |
| `RET` | `view-order-manuals` | Display information on how to buy printed copies of Emacs manuals. |
| `C-f` | `view-emacs-FAQ` | Display the Emacs Frequently Asked Questions (FAQ) file. |
| `C-e` | `view-external-packages` | Display info on where to get more Emacs packages. |
| `C-d` | `view-emacs-debugging` | Display info on how to debug Emacs problems. |
| `C-c` | `describe-copying` | Display info on how you may redistribute copies of GNU Emacs. |
| `C-a` | `about-emacs` | Display the *About GNU Emacs* buffer. |
| `?` | `help-for-help` | Help command. |
| `.` | `display-local-help` | Display in the echo area `kbd-help' or `help-echo' text at point. |
| `<f1>` | `help-for-help` | Help command. |
| `<help>` | `help-for-help` | Help command. |
| `C-h` | `help-for-help` | Help command. |


## Meow states

### Meow normal

| Key | Command | Description |
| --- | --- | --- |
| `SPC` | `meow-keypad` | Enter keypad state and convert inputs. |
| `'` | `repeat` | Repeat most recently executed command. |
| `+` | `+my/toggle-bool-or-dec` | Toggle boolean at point, or decrement number by AMOUNT. |
| `,` | `meow-inner-of-thing` | Select inner (excluding delimiters) of THING. |
| `-` | `negative-argument` | Begin a negative numeric argument for the next command. |
| `.` | `meow-bounds-of-thing` | Select bounds (including delimiters) of THING. |
| `0` | `meow-expand-0` |  |
| `1` | `meow-expand-1` |  |
| `2` | `meow-expand-2` |  |
| `3` | `meow-expand-3` |  |
| `4` | `meow-expand-4` |  |
| `5` | `meow-expand-5` |  |
| `6` | `meow-expand-6` |  |
| `7` | `meow-expand-7` |  |
| `8` | `meow-expand-8` |  |
| `9` | `meow-expand-9` |  |
| `;` | `meow-reverse` | Just exchange point and mark. |
| `=` | `+my/toggle-bool-or-inc` | Toggle boolean at point, or increment number by AMOUNT. |
| `A` | `meow-open-below` | Open a newline below and switch to INSERT state. |
| `B` | `meow-back-symbol` | Select to the beginning the previous Nth symbol. |
| `D` | `meow-backward-delete` | Backward delete one char. |
| `E` | `meow-next-symbol` | Select to the end of the next Nth symbol. |
| `G` | `meow-grab` | Create secondary selection or a marker if no region available. |
| `H` | `meow-left-expand` | Activate char selection, then move left. |
| `I` | `meow-open-above` | Open a newline above and switch to INSERT state. |
| `J` | `meow-next-expand` | Activate char selection, then move to the next line. |
| `K` | `meow-prev-expand` | Activate char selection, then move to the previous line. |
| `L` | `meow-right-expand` | Activate char selection, then move right. |
| `O` | `meow-to-block` | Expand to next block. |
| `Q` | `meow-goto-line` | Goto line, recenter and select that line. |
| `R` | `meow-swap-grab` | Swap region and secondary selection. |
| `U` | `meow-undo-in-selection` | Cancel undo in current region. |
| `W` | `meow-mark-symbol` | Mark current symbol under cursor. |
| `X` | `meow-goto-line` | Goto line, recenter and select that line. |
| `Y` | `meow-sync-grab` | Sync secondary selection with current region. |
| `[` | `meow-beginning-of-thing` | Select to the beginning of THING. |
| `]` | `meow-end-of-thing` | Select to the end of THING. |
| `a` | `meow-append` | Move to the end of selection, switch to INSERT state. |
| `b` | `meow-back-word` | Select to the beginning the previous Nth word. |
| `c` | `meow-change` | Kill current selection and switch to INSERT state. |
| `d` | `meow-delete` | Run command on C-d. |
| `e` | `meow-next-word` | Select to the end of the next Nth word. |
| `f` | `meow-find` | Find the next N char read from minibuffer. |
| `g` | `meow-cancel-selection` | Cancel selection. |
| `h` | `meow-left` | Move to left. |
| `i` | `meow-insert` | Move to the start of selection, switch to INSERT state. |
| `j` | `meow-next` | Move to the next line. |
| `k` | `meow-prev` | Move to the previous line. |
| `l` | `meow-right` | Move to right. |
| `m` | `meow-join` | Select the indentation between this line to the non empty previous line. |
| `n` | `meow-search` | Search and select with the car of current `regexp-search-ring'. |
| `o` | `meow-block` | Mark the block or expand to parent block. |
| `p` | `meow-yank` | Yank. |
| `q` | `meow-quit` | Quit current window or buffer. |
| `r` | `meow-replace` | Replace current selection with yank. |
| `s` | `meow-kill` | Kill region. |
| `t` | `meow-till` | Forward till the next N char read from minibuffer. |
| `u` | `meow-undo` | Cancel current selection then undo. |
| `v` | `meow-visit` | Read a string from minibuffer, then find and select it. |
| `w` | `meow-mark-word` | Mark current word under cursor. |
| `x` | `meow-line` | Select the current line, eol is not included. |
| `y` | `meow-save` | Copy, like command `kill-ring-save'. |
| `z` | `meow-pop-selection` |  |
| `<escape>` | `ignore` | Ignore ARGUMENTS, do nothing, and return nil. |

### Meow motion

| Key | Command | Description |
| --- | --- | --- |
| `k` | `meow-prev` | Move to the previous line. |
| `j` | `meow-next` | Move to the next line. |
| `SPC` | `meow-keypad` | Enter keypad state and convert inputs. |
| `<escape>` | `ignore` | Ignore ARGUMENTS, do nothing, and return nil. |

### Meow insert

| Key | Command | Description |
| --- | --- | --- |
| `<escape>` | `meow-insert-exit` | Switch to NORMAL state. |

### Meow keypad

| Key | Command | Description |
| --- | --- | --- |
| `<escape>` | `meow-keypad-quit` | Quit keypad state. |
| `<backspace>` | `meow-keypad-undo` | Pop the last input. |
| `DEL` | `meow-keypad-undo` | Pop the last input. |


## Mode maps

### Magit

| Key | Command | Description |
| --- | --- | --- |
| `N` | `forge-dispatch` |  |
| `'` | `forge-dispatch` |  |
| `C-w` | `magit-copy-section-value` | Save the value of the current section for later use. |
| `C-c` | *prefix* | opens `C-c…` |
| `>` | `magit-sparse-checkout` |  |
| `!` | `magit-run` | Run git or another command, or launch a graphical utility. |
| `$` | `magit-process-buffer` | Display the current repository's process buffer. |
| `%` | `magit-worktree` | Act on a worktree. |
| `Z` | `magit-worktree` | Act on a worktree. |
| `z` | `magit-stash` | Stash uncommitted changes. |
| `Y` | `magit-cherry` | Show commits in a branch that are not merged in the upstream branch. |
| `y` | `magit-show-refs` | List and compare references in a dedicated buffer. |
| `X` | `magit-reset` | Reset the `HEAD', index and/or worktree to a previous state. |
| `x` | `magit-reset-quickly` | Reset the `HEAD' and index to COMMIT, and possibly the working tree. |
| `W` | `magit-patch` |  |
| `w` | `magit-am` | Apply patches received by email. |
| `V` | `magit-revert` | Revert existing commits, with or without creating new commits. |
| `v` | `magit-revert-no-commit` | Revert COMMIT by applying it in reverse to the worktree. |
| `U` | `magit-unstage-all` | Remove all changes from the staging area. |
| `u` | `magit-unstage-files` | Read one or more files and unstage all changes to those files. |
| `T` | `magit-notes` | Edit notes attached to commits. |
| `t` | `magit-tag` | Create or delete a tag. |
| `S` | `magit-stage-modified` | Stage all changes to files modified in the worktree. |
| `s` | `magit-stage-files` | Read one or more files and stage all changes in those files. |
| `R` | `magit-file-rename` | Rename or move FILE to NEWNAME. |
| `r` | `magit-rebase` | Transplant commits and/or modify existing commits. |
| `:` | `magit-git-command` | Execute COMMAND asynchronously; display output. |
| `Q` | `magit-git-command` | Execute COMMAND asynchronously; display output. |
| `q` | `magit-mode-bury-buffer` | Bury or kill the current buffer. |
| `P` | `magit-push` | Push to another repository. |
| `O` | `magit-subtree` |  |
| `o` | `magit-submodule` | Act on a submodule. |
| `M` | `magit-remote` | Add, configure or remove a remote. |
| `m` | `magit-merge` | Merge branches. |
| `L` | `magit-log-refresh` | Change the arguments used for the log(s) in the current buffer. |
| `l` | `magit-log` | Show a commit or reference log. |
| `K` | `magit-file-untrack` | Untrack the selected FILES or one file read in the minibuffer. |
| `k` | `magit-delete-thing` | This is a placeholder command, which signals an error if called. |
| `J` | `magit-display-repository-buffer` | Display a Magit buffer belonging to the current Git repository. |
| `j` | `magit-status-quick` | Show the status of the current Git repository, maybe without refreshing. |
| `I` | `magit-init` | Initialize a Git repository, then show its status. |
| `i` | `magit-gitignore` |  |
| `H` | `magit-describe-section` | Show information about the section at point. |
| `?` | `magit-dispatch` | Invoke a Magit command from a list of available commands. |
| `h` | `magit-dispatch` | Invoke a Magit command from a list of available commands. |
| `G` | `magit-refresh-all` | Refresh all buffers belonging to the current repository. |
| `g` | `magit-refresh` | Refresh some buffers belonging to the current repository. |
| `F` | `magit-pull` | Pull from another repository. |
| `f` | `magit-fetch` | Fetch from another repository. |
| `E` | `magit-ediff` |  |
| `e` | `magit-ediff-dwim` |  |
| `D` | `magit-diff-refresh` | Change the arguments used for the diff(s) in the current buffer. |
| `d` | `magit-diff` | Show changes between different versions. |
| `C` | `magit-clone` | Clone a repository. |
| `c` | `magit-commit` | Create a new commit or replace an existing commit. |
| `B` | `magit-bisect` | Narrow in on the commit that introduced a bug. |
| `b` | `magit-branch` | Add, configure or remove a branch. |
| `A` | `magit-cherry-pick` | Apply or transplant commits. |
| `a` | `magit-cherry-apply` | Apply the changes in COMMITS but do not commit them. |
| `0` | `magit-diff-default-context` | Reset context for diff hunks to the default height. |
| `-` | `magit-diff-less-context` | Decrease the context for diff hunks by COUNT lines. |
| `+` | `magit-diff-more-context` | Increase the context for diff hunks by COUNT lines. |
| `DEL` | `magit-diff-show-or-scroll-down` | Update the commit or diff buffer for the thing at point. |
| `S-SPC` | `magit-diff-show-or-scroll-down` | Update the commit or diff buffer for the thing at point. |
| `SPC` | `magit-diff-show-or-scroll-up` | Update the commit or diff buffer for the thing at point. |
| `M-<tab>` | `magit-section-cycle-diffs` | Cycle visibility of diff-related sections in the current buffer. |
| `ESC` | *prefix* | opens `ESC…` |
| `RET` | `magit-visit-thing` | This is a placeholder command, which may signal an error if called. |
| `C-<return>` | `magit-visit-thing` | This is a placeholder command, which may signal an error if called. |
| `C-c` | *prefix* | opens `C-c…` |
| `TAB` | `magit-section-toggle` | Toggle visibility of the body of the current section. |
| `ESC` | *prefix* | opens `ESC…` |
| `-` | `negative-argument` | Begin a negative numeric argument for the next command. |
| `0` | `digit-argument` | Part of the numeric argument for the next command. |
| `1` | `magit-section-show-level-1` | Show surrounding sections on first level. |
| `2` | `magit-section-show-level-2` | Show surrounding sections up to second level. |
| `3` | `magit-section-show-level-3` | Show surrounding sections up to third level. |
| `4` | `magit-section-show-level-4` | Show surrounding sections up to fourth level. |
| `5..9` | `digit-argument` | Part of the numeric argument for the next command. |
| `^` | `magit-section-up` | Move to the beginning of the parent section. |
| `n` | `magit-section-forward` | Move to the beginning of the next visible section. |
| `p` | `magit-section-backward` | Move to the beginning of the current or the previous visible section. |
| `<backtab>` | `magit-section-cycle-global` | Cycle visibility of all sections in the current buffer. |
| `M-<tab>` | `magit-section-cycle` | Cycle visibility of current section and its children. |
| `C-<tab>` | `magit-section-cycle` | Cycle visibility of current section and its children. |
| `<left-fringe>` | *prefix* | opens `<left-fringe>…` |

#### Magit C-c prefix

| Key | Command | Description |
| --- | --- | --- |
| `F` | `forge-pull` |  |
| `f` | `forge-dispatch` |  |
| `C-w` | `magit-copy-thing` | This is a placeholder command, which signals an error if called. |
| `C-o` | `magit-browse-thing` | This is a placeholder command, which may signal an error if called. |
| `C-e` | `magit-edit-thing` | This is a placeholder command, which may signal an error if called. |
| `C-r` | `magit-next-reference` | Move to the next Git reference appearing in the current buffer. |
| `C-c` | `magit-dispatch` | Invoke a Magit command from a list of available commands. |

#### Magit ESC prefix

| Key | Command | Description |
| --- | --- | --- |
| `w` | `magit-copy-buffer-revision` | Save the revision of the current buffer for later use. |
| `TAB` | `magit-dired-jump` | Visit file at point using Dired. |

#### Magit C-c prefix

| Key | Command | Description |
| --- | --- | --- |
| `TAB` | `magit-section-cycle` | Cycle visibility of current section and its children. |

#### Magit ESC prefix

| Key | Command | Description |
| --- | --- | --- |
| `4` | `magit-section-show-level-4-all` | Show all sections up to fourth level. |
| `3` | `magit-section-show-level-3-all` | Show all sections up to third level. |
| `2` | `magit-section-show-level-2-all` | Show all sections up to second level. |
| `1` | `magit-section-show-level-1-all` | Show all sections on first level. |
| `n` | `magit-section-forward-sibling` | Move to the beginning of the next sibling section. |
| `p` | `magit-section-backward-sibling` | Move to the beginning of the previous sibling section. |

#### Magit <left-fringe> prefix

| Key | Command | Description |
| --- | --- | --- |
| `<mouse-2>` | `magit-mouse-toggle-section` | Toggle visibility of the clicked section. |
| `<mouse-1>` | `magit-mouse-toggle-section` | Toggle visibility of the clicked section. |

### Org

| Key | Command | Description |
| --- | --- | --- |
| `s-<f7>` | `dslide-deck-start` | Start presentation or secondary action. |
| `<` | `anonymous` |  |
| `s-<return>` | `rect-hydra/body` | Call the body in the "rect-hydra" hydra. |
| `C-#` | `org-table-rotate-recalc-marks` | Rotate the recalculation mark in the first column. |
| `C-j` | `org-return-and-maybe-indent` | Goto next table row, or insert a newline, maybe indented. |
| `RET` | `org-return` | Goto next table row or insert a newline. |
| `C-'` | `org-cycle-agenda-files` | Cycle through the files in `org-agenda-files'. |
| `C-,` | `org-cycle-agenda-files` | Cycle through the files in `org-agenda-files'. |
| `C-S-<return>` | `org-insert-todo-heading-respect-content` | Call `org-insert-todo-heading', inserting after current subtree. |
| `C-<return>` | `org-insert-heading-respect-content` | Insert heading with `org-insert-heading-respect-content' set to t. |
| `|` | `org-force-self-insert` | Needed to enforce self-insert under remapping. |
| `C-x` | *prefix* | opens `C-x…` |
| `C-S-<down>` | `org-shiftcontroldown` | Change timestamps synchronously down in CLOCK log lines. |
| `C-S-<up>` | `org-shiftcontrolup` | Change timestamps synchronously up in CLOCK log lines. |
| `C-S-<left>` | `org-shiftcontrolleft` | Switch to previous TODO set. |
| `C-S-<right>` | `org-shiftcontrolright` | Switch to next TODO set. |
| `S-<right>` | `org-shiftright` | Act on the current element according to context. |
| `S-<left>` | `org-shiftleft` | Act on current element according to context. |
| `S-<down>` | `org-shiftdown` | Act on current element according to context. |
| `S-<up>` | `org-shiftup` | Act on current element according to context. |
| `M-S-<down>` | `org-shiftmetadown` | Drag the line at point down. |
| `M-S-<up>` | `org-shiftmetaup` | Drag the line at point up. |
| `M-S-<right>` | `org-shiftmetaright` | Demote subtree or insert table column. |
| `M-S-<left>` | `org-shiftmetaleft` | Promote subtree or delete table column. |
| `C-M-S-<left>` | `org-decrease-number-at-point` | Decrement the number at point. |
| `C-M-S-<right>` | `org-increase-number-at-point` | Increment the number at point. |
| `M-<down>` | `org-metadown` | Move subtree down or move table row down. |
| `M-<up>` | `org-metaup` | Move subtree up or move table row up. |
| `M-<right>` | `org-metaright` | Demote heading, list item at point or move table column right. |
| `M-<left>` | `org-metaleft` | Promote heading, list item at point or move table column left. |
| `M-S-<return>` | `org-insert-todo-heading` | Insert a new heading with the same level and TODO state as current heading. |
| `S-RET` | `org-table-copy-down` | Copy the value of the current field one row below. |
| `S-<return>` | `org-table-copy-down` | Copy the value of the current field one row below. |
| `<backtab>` | `org-shifttab` | Global visibility cycling or move to previous table field. |
| `S-TAB` | `org-shifttab` | Global visibility cycling or move to previous table field. |
| `ESC` | *prefix* | opens `ESC…` |
| `TAB` | `org-cycle` | TAB-action and visibility cycling for Org mode. |
| `C-c` | *prefix* | opens `C-c…` |

#### Org C-x prefix

| Key | Command | Description |
| --- | --- | --- |
| `n` | *prefix* | opens `n…` |

#### Org ESC prefix

| Key | Command | Description |
| --- | --- | --- |
| `C-y` | `org-rich-yank` | Yank, surrounded by #+BEGIN_SRC block with major mode of originating buffer. |
| `h` | `org-mark-element` | Put point at beginning of this element, mark at end. |
| `{` | `org-backward-element` | Move backward by one element. |
| `}` | `org-forward-element` | Move forward by one element. |
| `C-t` | `org-transpose-element` | Transpose current and previous elements, keeping blank lines between. |
| `S-<down>` | `org-shiftmetadown` | Drag the line at point down. |
| `S-<up>` | `org-shiftmetaup` | Drag the line at point up. |
| `S-<right>` | `org-shiftmetaright` | Demote subtree or insert table column. |
| `S-<left>` | `org-shiftmetaleft` | Promote subtree or delete table column. |
| `<down>` | `org-metadown` | Move subtree down or move table row down. |
| `<up>` | `org-metaup` | Move subtree up or move table row up. |
| `<right>` | `org-metaright` | Demote heading, list item at point or move table column right. |
| `<left>` | `org-metaleft` | Promote heading, list item at point or move table column left. |
| `RET` | `org-meta-return` | Insert a new heading or wrap a region in a table. |
| `S-RET` | `org-insert-todo-heading` | Insert a new heading with the same level and TODO state as current heading. |
| `TAB` | `nil` |  |

#### Org C-c prefix

| Key | Command | Description |
| --- | --- | --- |
| `C-h` | `org-preview-html-mode` | (Optionally) live preview for Org exports to HTML. |
| `C-g` | `grip-mode` | Live Markdown preview with grip. |
| `C-v` | *prefix* | opens `C-v…` |
| `C-,` | `org-insert-structure-template` | Insert a block structure of the type #+begin_foo/#+end_foo. |
| `C-*` | `org-list-make-subtree` | Convert the plain list at point into a subtree. |
| `@` | `org-mark-subtree` | Mark the current subtree. |
| `:` | `org-toggle-fixed-width` | Toggle fixed-width markup. |
| `C-e` | `org-export-dispatch` | Export dispatcher for Org mode. |
| `{` | `org-table-toggle-formula-debugger` | Toggle the formula debugger in tables. |
| `}` | `org-table-toggle-coordinate-overlays` | Toggle the display of Row/Column numbers in tables. |
| `C-a` | `org-attach` | The dispatcher for attachment commands. |
| `~` | `org-table-create-with-table.el` | Use the table.el package to insert a new table. |
| `|` | `org-table-create-or-convert-from-region` | Convert region to table, or create an empty table. |
| `"` | *prefix* | opens `"…` |
| ``` | `org-table-edit-field` | Edit table field in a different window. |
| `'` | `org-edit-special` | Call a special editor for the element at point. |
| `=` | `org-table-eval-formula` | Replace the table field value at the cursor by the result of a calculation. |
| `+` | `org-table-sum` | Sum numbers in region of current table column. |
| `?` | `org-table-field-info` | Show info about the current field, and highlight any reference at point. |
| `#` | `org-update-statistics-cookies` | Update the statistics cookie, either from TODO or from checkboxes. |
| `C-k` | `org-kill-note-or-show-branches` | Abort storing current note, or show just branches. |
| `C-c` | `org-ctrl-c-ctrl-c` | Set tags in headline, or update according to changed information at point. |
| `^` | `org-sort` | Call `org-sort-entries', `org-table-sort-lines' or `org-sort-list'. |
| `TAB` | `org-ctrl-c-tab` | Toggle columns width in a table, or show children. |
| `*` | `org-ctrl-c-star` | Compute table, or change heading status of lines. |
| `-` | `org-ctrl-c-minus` | Insert separator line in table or modify bullet status of line. |
| `]` | `org-remove-file` | Remove current file from the list of files in variable `org-agenda-files'. |
| `[` | `org-agenda-file-to-front` | Move/add the current file to the top of the agenda file list. |
| `<` | `org-date-from-calendar` | Insert time stamp corresponding to cursor date in *Calendar* buffer. |
| `>` | `org-goto-calendar` | Go to the Emacs calendar at the current date. |
| `C-y` | `org-evaluate-time-range` | Evaluate a time range by computing the difference between start and end. |
| `,` | `org-priority` | Change the priority of an item. |
| `!` | `org-timestamp-inactive` | Insert an inactive time stamp. |
| `.` | `org-timestamp` | Prompt for a date/time and insert a time stamp. |
| `C-z` | `org-add-note` | Add a note to the current entry. |
| `&` | `org-mark-ring-goto` | Jump to the previous position in the mark ring. |
| `%` | `org-mark-ring-push` | Put the current position into the mark ring and rotate it. |
| `C-o` | `org-open-at-point` | Open thing at point. |
| `C-l` | `org-insert-link` | Insert a link.  At the prompt, enter the link. |
| `RET` | `org-ctrl-c-ret` | Call `org-table-hline-and-move' or `org-insert-heading'. |
| `\` | `org-match-sparse-tree` | Create a sparse tree according to tags string MATCH. |
| `/` | `org-sparse-tree` | Create a sparse tree, prompt for the details. |
| `C-w` | `org-refile` | Move the entry or entries at point to another heading. |
| `;` | `org-toggle-comment` | Change the COMMENT state of an entry. |
| `C-d` | `org-deadline` | Insert a "DEADLINE:" string with a timestamp to make a deadline. |
| `C-s` | `org-schedule` | Insert a "SCHEDULED:" string with a timestamp to schedule an item. |
| `C-q` | `org-set-tags-command` | Set the tags for the current visible entry. |
| `C-t` | `org-todo` | Change the TODO state of an item. |
| `C-j` | `org-goto` | Look up a different location in the current file, keeping current visibility. |
| `$` | `org-archive-subtree` | Move the current subtree to the archive. |
| `ESC` | *prefix* | opens `ESC…` |
| `C-b` | `org-backward-heading-same-level` | Move backward to the ARG'th subheading at same level as this one. |
| `C-f` | `org-forward-heading-same-level` | Move forward to the ARG'th subheading at same level as this one. |
| `C-_` | `org-down-element` | Move to inner element. |
| `C-^` | `org-up-element` | Move to upper element. |
| `C-r` | `org-fold-reveal` | Show current entry, hierarchy above it, and the following headline. |
| `<right>` | `org-shiftright` | Act on the current element according to context. |
| `<left>` | `org-shiftleft` | Act on current element according to context. |
| `<down>` | `org-shiftdown` | Act on current element according to context. |
| `<up>` | `org-shiftup` | Act on current element according to context. |
| `C-<tab>` | `org-cycle-force-archived` | Cycle subtree even if it is archived. |
| `C-x` | *prefix* | opens `C-x…` |

### Dired

| Key | Command | Description |
| --- | --- | --- |
| `C-c` | *prefix* | opens `C-c…` |
| `RET` | `dired-find-file` | In Dired, visit the file or directory named on this line. |
| `C-o` | `dired-display-file` | In Dired, display this file or directory in another window. |
| `C-t` | *prefix* | opens `C-t…` |
| `ESC` | *prefix* | opens `ESC…` |
| `SPC` | `dired-next-line` | Move down ARG lines, then position at filename. |
| `!` | `dired-do-shell-command` | Run a shell command COMMAND on the marked files. |
| `#` | `dired-flag-auto-save-files` | Flag for deletion files whose names suggest they are auto save files. |
| `$` | `dired-hide-subdir` | Hide or unhide the current subdirectory and move to next directory. |
| `%` | *prefix* | opens `%…` |
| `&` | `dired-do-async-shell-command` | Run a shell command COMMAND on the marked files asynchronously. |
| `(` | `dired-hide-details-mode` | Toggle visibility of detailed information in current Dired buffer. |
| `)` | `dired-gitignore-mode` | Toggle `dired-gitignore-mode'. |
| `*` | *prefix* | opens `*…` |
| `+` | `dired-create-directory` | Create a directory called DIRECTORY. |
| `.` | `dired-clean-directory` | Flag numerical backups for deletion. |
| `:` | *prefix* | opens `:…` |
| `<` | `dired-prev-dirline` | Goto ARGth previous directory file line. |
| `=` | `dired-diff` | Compare file at point with FILE using `diff'. |
| `>` | `dired-next-dirline` | Goto ARGth next directory file line. |
| `?` | `dired-summary` | Summarize basic Dired commands and show recent Dired errors. |
| `@` | `tramp-dired-find-file-with-sudo` | Visit the file or directory named on this line as the superuser. |
| `A` | `dired-do-find-regexp` | Find all matches for REGEXP in all marked files. |
| `B` | `dired-do-byte-compile` | Byte compile marked (or next ARG) Emacs Lisp files. |
| `C` | `dired-do-copy` | Copy all marked (or next ARG) files, or copy the current file. |
| `D` | `dired-do-delete` | Delete all marked (or next ARG) files. |
| `E` | `dired-do-open` | Open all marked (or next ARG) files using an external program. |
| `G` | `dired-do-chgrp` | Change the group of the marked (or next ARG) files. |
| `H` | `dired-do-hardlink` | Add names (hard links) current file or all marked (or next ARG) files. |
| `I` | `dired-do-info` | In Dired, run `info' on this file. |
| `L` | `dired-do-load` | Load the marked (or next ARG) Emacs Lisp files. |
| `M` | `dired-do-chmod` | Change the mode of the marked (or next ARG) files. |
| `N` | `dired-do-man` | In Dired, run `man' on this file. |
| `O` | `dired-do-chown` | Change the owner of the marked (or next ARG) files. |
| `P` | `dired-do-print` | Print the marked (or next ARG) files. |
| `Q` | `dired-do-find-regexp-and-replace` | Replace matches of FROM with TO, in all marked files. |
| `R` | `dired-do-rename` | Rename current file or all marked (or next ARG) files. |
| `S` | `dired-quick-sort-transient` |  |
| `T` | `dired-do-touch` | Change the timestamp of the marked (or next ARG) files. |
| `U` | `dired-unmark-all-marks` | Remove all marks from all files in the Dired buffer. |
| `W` | `browse-url-of-dired-file` | In Dired, ask a WWW browser to display the file named on this line. |
| `X` | `dired-do-shell-command` | Run a shell command COMMAND on the marked files. |
| `Y` | `dired-do-relsymlink` | Relative symlink all marked (or next ARG) files into a directory. |
| `Z` | `dired-do-compress` | Compress or uncompress marked (or next ARG) files. |
| `^` | `dired-up-directory` | Run Dired on parent directory of current directory. |
| `a` | `dired-find-alternate-file` | In Dired, visit file or directory on current line via `find-alternate-file'. |
| `c` | `dired-do-compress-to` | Compress selected files and directories to an archive. |
| `d` | `dired-flag-file-deletion` | In Dired, flag the current line's file for deletion. |
| `e..f` | `dired-find-file` | In Dired, visit the file or directory named on this line. |
| `g` | `revert-buffer` | Replace current buffer text with the text of the visited file on disk. |
| `i` | `dired-maybe-insert-subdir` | Insert this subdirectory into the same Dired buffer. |
| `j` | `dired-goto-file` | Go to line describing file FILE in this Dired buffer. |
| `k` | `dired-do-kill-lines` | Remove all marked lines, or the next ARG lines. |
| `l` | `dired-do-redisplay` | Redisplay all marked (or next ARG) files. |
| `m` | `dired-mark` | Mark the file at point in the Dired buffer. |
| `n` | `dired-next-line` | Move down ARG lines, then position at filename. |
| `o` | `dired-find-file-other-window` | In Dired, visit this file or directory in another window. |
| `p` | `dired-previous-line` | Move up ARG lines, then position at filename. |
| `s` | `dired-sort-toggle-or-edit` | Toggle sorting by date, and refresh the Dired buffer. |
| `t` | `dired-toggle-marks` | Toggle marks: marked files become unmarked, and vice versa. |
| `u` | `dired-unmark` | Unmark the file at point in the Dired buffer. |
| `v` | `dired-view-file` | In Dired, examine a file in view mode, returning to Dired when done. |
| `w` | `dired-copy-filename-as-kill` | Copy names of marked (or next ARG) files into the kill ring. |
| `x` | `dired-do-flagged-delete` | In Dired, delete the files flagged for deletion. |
| `y` | `dired-show-file-type` | Print the type of FILE, according to the `file' command. |
| `~` | `dired-flag-backup-files` | Flag all backup files (names ending with `~') for deletion. |
| `DEL` | `dired-unmark-backward` | In Dired, move up lines and remove marks or deletion flags there. |
| `<touchscreen-hold>` | `dired-enable-click-to-select-mode` | Enable `dired-click-to-select-mode' and mark the file under EVENT. |
| `S-SPC` | `dired-previous-line` | Move up ARG lines, then position at filename. |
| `<follow-link>` | `mouse-face` |  |
| `<mouse-2>` | `dired-mouse-find-file-other-window` | In Dired, visit the file or directory name you click on in another window. |
| `g` | `revert-buffer` | Replace current buffer text with the text of the visited file on disk. |
| `<` | `beginning-of-buffer` | Move point to the beginning of the buffer. |
| `>` | `end-of-buffer` | Move point to the end of the buffer. |
| `h` | `describe-mode` | Display documentation of current major mode and minor modes. |
| `?` | `describe-mode` | Display documentation of current major mode and minor modes. |
| `DEL` | `scroll-down-command` | Scroll text of selected window down ARG lines; or near full screen if no ARG. |
| `S-SPC` | `scroll-down-command` | Scroll text of selected window down ARG lines; or near full screen if no ARG. |
| `SPC` | `scroll-up-command` | Scroll text of selected window upward ARG lines; or near full screen if no ARG. |
| `q` | `quit-window` | Quit WINDOW and bury its buffer. |
| `9` | `digit-argument` | Part of the numeric argument for the next command. |
| `8` | `digit-argument` | Part of the numeric argument for the next command. |
| `7` | `digit-argument` | Part of the numeric argument for the next command. |
| `6` | `digit-argument` | Part of the numeric argument for the next command. |
| `5` | `digit-argument` | Part of the numeric argument for the next command. |
| `4` | `digit-argument` | Part of the numeric argument for the next command. |
| `3` | `digit-argument` | Part of the numeric argument for the next command. |
| `2` | `digit-argument` | Part of the numeric argument for the next command. |
| `1` | `digit-argument` | Part of the numeric argument for the next command. |
| `0` | `digit-argument` | Part of the numeric argument for the next command. |
| `-` | `negative-argument` | Begin a negative numeric argument for the next command. |

#### Dired C-c prefix

| Key | Command | Description |
| --- | --- | --- |
| `C-r` | `dired-rsync` | Asynchronously copy files in Dired to `DEST' using rsync. |
| `C-p` | `wdired-change-to-wdired-mode` | Put a Dired buffer in Writable Dired (WDired) mode. |
| `C-z` | *prefix* | opens `C-z…` |

#### Dired C-t prefix

| Key | Command | Description |
| --- | --- | --- |
| `e` | `image-dired-dired-edit-comment-and-tags` | Edit comment and tags of current or marked image files. |
| `C-t` | `image-dired-dired-toggle-marked-thumbs` | Toggle thumbnails in front of marked file names in the Dired buffer. |
| `f` | `image-dired-mark-tagged-files` | Mark files whose tag matches REGEXP. |
| `c` | `image-dired-dired-comment-files` | Add comment to current or marked files in Dired. |
| `.` | `image-dired-display-thumb` | Shorthand for `image-dired-display-thumbs' with prefix argument. |
| `a` | `image-dired-display-thumbs-append` | Append thumbnails to `image-dired-thumbnail-buffer'. |
| `x` | `image-dired-dired-display-external` | Display file at point using an external viewer. |
| `i` | `image-dired-dired-display-image` | Display current image file. |
| `j` | `image-dired-jump-thumbnail-buffer` | Jump to thumbnail buffer. |
| `r` | `image-dired-delete-tag` | Remove tag for selected file(s). |
| `t` | `image-dired-tag-files` | Tag file(s) which are marked in a Dired buffer. |
| `d` | `image-dired-display-thumbs` | Display thumbnails of all marked files, in `image-dired-thumbnail-buffer'. |

#### Dired ESC prefix

| Key | Command | Description |
| --- | --- | --- |
| `s` | *prefix* | opens `s…` |
| `$` | `dired-hide-all` | Hide all subdirectories, leaving only their header lines. |
| `G` | `dired-goto-subdir` | Go to end of header line of inserted directory DIR in this Dired buffer. |
| `}` | `dired-next-marked-file` | Move to the ARGth next marked file. |
| `{` | `dired-prev-marked-file` | Move to the ARGth previous marked file. |
| `C-p` | `dired-prev-subdir` | Go to previous subdirectory, regardless of level. |
| `C-n` | `dired-next-subdir` | Go to next subdirectory, regardless of level. |
| `C-u` | `dired-tree-up` | Go up ARG levels in the Dired tree. |
| `C-d` | `dired-tree-down` | Go down in the Dired tree. |
| `DEL` | `dired-unmark-all-files` | Remove a specific mark (or any mark) from every file. |

#### Dired % prefix

| Key | Command | Description |
| --- | --- | --- |
| `&` | `dired-flag-garbage-files` | Flag for deletion all files that match `dired-garbage-files-regexp'. |
| `Y` | `dired-do-relsymlink-regexp` | RelSymlink all marked files containing REGEXP to NEWNAME. |
| `S` | `dired-do-symlink-regexp` | Symlink selected files whose names match REGEXP to NEWNAME. |
| `R` | `dired-do-rename-regexp` | Rename selected files whose names match REGEXP to NEWNAME. |
| `H` | `dired-do-hardlink-regexp` | Hardlink selected files whose names match REGEXP to NEWNAME. |
| `C` | `dired-do-copy-regexp` | Copy selected files whose names match REGEXP to NEWNAME. |
| `r` | `dired-do-rename-regexp` | Rename selected files whose names match REGEXP to NEWNAME. |
| `m` | `dired-mark-files-regexp` | Mark all files matching REGEXP for use in later commands. |
| `g` | `dired-mark-files-containing-regexp` | Mark all files with contents containing REGEXP for use in later commands. |
| `d` | `dired-flag-files-regexp` | In Dired, flag all files containing the specified REGEXP for deletion. |
| `l` | `dired-downcase` | Rename all marked (or next ARG) files to lower case. |
| `u` | `dired-upcase` | Rename all marked (or next ARG) files to upper case. |

#### Dired * prefix

| Key | Command | Description |
| --- | --- | --- |
| `t` | `dired-toggle-marks` | Toggle marks: marked files become unmarked, and vice versa. |
| `C-p` | `dired-prev-marked-file` | Move to the ARGth previous marked file. |
| `C-n` | `dired-next-marked-file` | Move to the ARGth next marked file. |
| `DEL` | `dired-unmark-backward` | In Dired, move up lines and remove marks or deletion flags there. |
| `!` | `dired-unmark-all-marks` | Remove all marks from all files in the Dired buffer. |
| `?` | `dired-unmark-all-files` | Remove a specific mark (or any mark) from every file. |
| `u` | `dired-unmark` | Unmark the file at point in the Dired buffer. |
| `m` | `dired-mark` | Mark the file at point in the Dired buffer. |
| `s` | `dired-mark-subdir-files` | Mark all files except `.' and `..' in current subdirectory. |
| `c` | `dired-change-marks` | Change all OLD marks to NEW marks. |
| `N` | `dired-number-of-marked-files` | Display the number and total size of the marked files. |
| `%` | `dired-mark-files-regexp` | Mark all files matching REGEXP for use in later commands. |
| `@` | `dired-mark-symlinks` | Mark all symbolic links. |
| `/` | `dired-mark-directories` | Mark all directory file lines except `.' and `..'. |
| `*` | `dired-mark-executables` | Mark all executable files. |

#### Dired : prefix

| Key | Command | Description |
| --- | --- | --- |
| `e` | `epa-dired-do-encrypt` | Encrypt marked files. |
| `s` | `epa-dired-do-sign` | Sign marked files. |
| `v` | `epa-dired-do-verify` | Verify marked files. |
| `d` | `epa-dired-do-decrypt` | Decrypt marked files. |

### Corfu

| Key | Command | Description |
| --- | --- | --- |
| `TAB` | `corfu-complete` | Complete current input. |
| `RET` | `corfu-insert` | Insert current candidate. |
| `C-g` | `corfu-quit` | Quit Corfu completion. |
| `ESC` | *prefix* | opens `ESC…` |
| `<up>` | `corfu-previous` | Go backward N candidates. |
| `<down>` | `corfu-next` | Go forward N candidates. |

### Minibuffer

| Key | Command | Description |
| --- | --- | --- |
| `C-c` | *prefix* | opens `C-c…` |
| `C-x` | *prefix* | opens `C-x…` |
| `RET` | `exit-minibuffer` | Terminate this minibuffer argument. |
| `C-j` | `exit-minibuffer` | Terminate this minibuffer argument. |
| `C-g` | `minibuffer-keyboard-quit` | Abort recursive edit. |
| `C-<tab>` | `file-cache-minibuffer-complete` | Complete a filename in the minibuffer using a preloaded cache. |
| `TAB` | `undefined` | Insert the character you type. |
| `<XF86Back>` | `previous-history-element` | Insert into the minibuffer the Nth previous element of minibuffer history. |
| `<up>` | `previous-line-or-history-element` | Move cursor vertically up ARG lines, or to the previous history element. |
| `<prior>` | `previous-history-element` | Insert into the minibuffer the Nth previous element of minibuffer history. |
| `<XF86Forward>` | `next-history-element` | Insert into the minibuffer the Nth next element of minibuffer history. |
| `<down>` | `next-line-or-history-element` | Move cursor vertically down ARG lines, or to the next history element. |
| `<next>` | `next-history-element` | Insert into the minibuffer the Nth next element of minibuffer history. |
| `ESC` | *prefix* | opens `ESC…` |

