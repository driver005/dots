# Centaur Emacs keymap

Every entry is a **flow**: the keys you press and what happens.

## How to read it

| Notation | Meaning |
| --- | --- |
| `C-x` | hold Ctrl, press x |
| `M-x` | hold Alt/Option, press x (`ESC x` works too) |
| `C-x C-f` | press `C-x`, release, then `C-f` |
| `C-c A o` | press `C-c`, then `A`, then `o` |
| `SPC` | space bar; in Meow normal it starts the keypad |

A **prefix** is a key that only opens a menu. Example: `C-c` is a
menu; `C-c f` shows Flymake diagnostics. The tables below always
print the complete flow, not just the last key.

## Common tasks

| Want to | Press |
| --- | --- |
| Open a file | `C-x C-f` or `SPC x f` |
| Save | `C-s` or `C-x C-s` |
| Switch buffer | `C-x b` or `SPC x SPC b` |
| Search in project | `C-c r` (consult-ripgrep) |
| Git status | `C-x g` |
| Stage file/hunk | `C-x g`, then `s` |
| Commit | `C-x g`, then `c` |
| Org agenda | `C-c a` |
| AI chat | `C-c A e` |
| AI completion menu | `C-c A t` |
| Search this buffer's keys | `C-c K` |
| Ask what a key does | `C-h k`, then the key |

## Meow in practice

Meow is select-first: a movement key creates a selection, then a
command acts on it. Example to delete a word: `w` selects it, `s`
cuts it. `i` enters insert state; `ESC` returns to normal.

`SPC` opens Meow's keypad: plain keys become Ctrl chords.

| Flow | Result |
| --- | --- |
| `SPC x f` | `C-x C-f` — open file |
| `SPC x s` | `C-x C-s` — save |
| `SPC x SPC b` | `C-x b` — switch buffer (literal SPC) |
| `SPC c c` | `C-c C-c` — mode action |
| `SPC h k` | `C-h k` — describe key |

## Your additions

### AI menu: `C-c A`

| Keys | What it does |
| --- | --- |
| `C-c A A` | Overview of agent sessions |
| `C-c A O` | Pick an online search provider |
| `C-c A a` | Start an ACP agent shell (Claude/Codex/Gemini) |
| `C-c A e` | Chat with an LLM in a buffer |
| `C-c A g` | Generate an AI commit message |
| `C-c A i` | Ask the LLM to improve code |
| `C-c A k` | Ask about the region or buffer |
| `C-c A m` | Pick the LLM model |
| `C-c A o` | Search the symbol at point online |
| `C-c A s` | Summarize buffer or region |
| `C-c A t` | Tabby completion menu |

### Variants: `C-c v`

| Keys | What it does |
| --- | --- |
| `C-c v i a` | Convert to CamelCase |
| `C-c v i c` | Cycle identifier style |
| `C-c v i k` | Convert to kebab-case |
| `C-c v i l` | Convert to lowerCamelCase |
| `C-c v i s` | Convert to snake_case |
| `C-c v i t` | Convert to Capitalized Words |
| `C-c v i u` | Convert to UPPER_CASE |
| `C-c v r b` | Cycle text backward |
| `C-c v r f` | Cycle text: true/false, width/height, ... |

## Centaur menus

### `C-c` menu

| Keys | What it does |
| --- | --- |
| `C-c /` | Describe a chord as keypad input |
| `C-c 0` | Start a numeric argument |
| `C-c 1` | Start a numeric argument |
| `C-c 2` | Start a numeric argument |
| `C-c 3` | Start a numeric argument |
| `C-c 4` | Start a numeric argument |
| `C-c 5` | Start a numeric argument |
| `C-c 6` | Start a numeric argument |
| `C-c 7` | Start a numeric argument |
| `C-c 8` | Start a numeric argument |
| `C-c 9` | Start a numeric argument |
| `C-c <left>` | Switch back to an earlier window configuration saved by Winner mode. |
| `C-c <right>` | Cancel the current sequence of `winner-undo' commands. |
| `C-c ?` | Show Meow's cheat sheet |
| `C-c A A` | Overview of agent sessions |
| `C-c A O` | Pick an online search provider |
| `C-c A a` | Start an ACP agent shell (Claude/Codex/Gemini) |
| `C-c A e` | Chat with an LLM in a buffer |
| `C-c A g` | Generate an AI commit message |
| `C-c A i` | Ask the LLM to improve code |
| `C-c A k` | Ask about the region or buffer |
| `C-c A m` | Pick the LLM model |
| `C-c A o` | Search the symbol at point online |
| `C-c A s` | Summarize buffer or region |
| `C-c A t` | Tabby completion menu |
| `C-c C-<` | Find and mark all the parts of the buffer matching the currently active region |
| `C-c C-l` | Reload Emacs configurations. |
| `C-c C-r` | Reveal buffer/path depends on cursor condition. |
| `C-c C-z .` | Open URL at point using a configurable method. |
| `C-c C-z b` | Use a web browser to display BUFFER. |
| `C-c C-z e` | Ask Emacs to load URL into a buffer and show it in another window. |
| `C-c C-z r` | Use a web browser to display the current region. |
| `C-c C-z u` | Open URL using a configurable method. |
| `C-c C-z v` | Use a web browser to display FILE. |
| `C-c D` | Docker |
| `C-c ESC g` | Invoke a Magit command that acts on the visited file. |
| `C-c ESC x` | Run a command from any of the given MODES. |
| `C-c G` | Translate with prompt using the multiple dictionaries. |
| `C-c K` | Searchable keybindings for this buffer |
| `C-c T` | Disable current themes and enable THEME from `consult-themes'. |
| `C-c a A` | Start a new agent shell. |
| `C-c a G` | Gptel Menu |
| `C-c a a` | Start an ACP agent shell (Claude/Codex/Gemini) |
| `C-c a g` | Switch to or start a chat session with NAME. |
| `C-c c a` | Jump to hl-todo keywords in all `hl-todo-mode' enabled buffers. |
| `C-c c e` | Consult Colors Emacs |
| `C-c c f` | Display the properties of face FACE on FRAME. |
| `C-c c h` | Jump to hl-todo keywords in BUFFERS. |
| `C-c c i` | Show information about current file. |
| `C-c c l` | Find the Emacs Lisp source of LIBRARY. |
| `C-c c t` | Disable current themes and enable THEME from `consult-themes'. |
| `C-c c w` | Consult Colors Web |
| `C-c d G` | Translate with prompt using the multiple dictionaries. |
| `C-c d d` | A more dwim version of `fanyi-dwim'. |
| `C-c d f` | Translate WORD after trimming and collapsing whitespace. |
| `C-c d g` | Translate using `gt-default-translator'. |
| `C-c d h` | Invoke `fanyi-dwim' from history. |
| `C-c d p` | Speak content around point. |
| `C-c d s` | Setup `gt-default-translator' in user interface provided by transient. |
| `C-c d u` | Handle the texts with the utilities. |
| `C-c f` | List diagnostics for this buffer |
| `C-c g` | Translate using `gt-default-translator'. |
| `C-c h` | Insert string from HISTORY of current buffer. |
| `C-c i` | Full text search through info MANUALS. |
| `C-c k` | Display items in the `kill-ring' in another buffer. |
| `C-c l c` | Copy a visible link of a supported type to the kill ring with avy. |
| `C-c l o` | Use avy to open a visible link. |
| `C-c m` | Call the body in the "multiple-cursors-hydra" hydra. |
| `C-c n c` | Launches an `org-capture' process for a new or existing node. |
| `C-c n f` | Find and open an Org-roam node by its title or alias. |
| `C-c n g` | Build and possibly display a graph for NODE. |
| `C-c n i` | Find an Org-roam node and insert (where the point is) an "id:" link to it. |
| `C-c n j` | Create an entry in the daily-note for today. |
| `C-c n l` | Org Roam Buffer Toggle |
| `C-c n u` | Enable org-roam-ui. |
| `C-c o a` | Open the agenda |
| `C-c o b` | Switch between Org buffers. |
| `C-c o x` | Capture a note |
| `C-c q` | Use `vr/query-replace' like you would use `query-replace-regexp'. |
| `C-c r` | Search project text with ripgrep |
| `C-c s` | Show menu buffer for rg commands. |
| `C-c u` | Handle the texts with the utilities. |
| `C-c w` | Call the body in the "ace-window-hydra" hydra. |
| `C-c x` | Run commands quickly for current buffer. |

### `C-x` menu

| Keys | What it does |
| --- | --- |
| `C-x #` | Switch to next server editing buffer; say "Done" for current buffer. |
| `C-x $` | Set `selective-display' to ARG; clear it if no arg. |
| `C-x '` | Expand the abbrev before point, if there is an abbrev there. |
| `C-x (` | Record subsequent keyboard input, defining a keyboard macro. |
| `C-x )` | Finish defining a keyboard macro. |
| `C-x *` | Invoke the GNU Emacs Calculator. |
| `C-x +` | Balance the sizes of windows shown on the selected frame. |
| `C-x -` | Shrink height of WINDOW if its buffer doesn't need so many lines. |
| `C-x .` | Set the fill prefix to the current line up to point. |
| `C-x 0` | Close current window |
| `C-x 1` | Make current window fill the frame |
| `C-x 2` | Split window horizontally |
| `C-x 3` | Split window vertically |
| `C-x ;` | Set the comment column based on point. |
| `C-x <` | Scroll selected window display ARG columns left. |
| `C-x <left>` | In selected window switch to ARGth previous buffer. |
| `C-x <right>` | In selected window switch to ARGth next buffer. |
| `C-x =` | Print info on cursor position (on screen and within buffer). |
| `C-x >` | Scroll selected window display ARG columns right. |
| `C-x C-+` | Adjust the font size in the current buffer by INC steps. |
| `C-x C--` | Adjust the font size in the current buffer by INC steps. |
| `C-x C-0` | Adjust the font size in the current buffer by INC steps. |
| `C-x C-;` | Comment or uncomment current line and leave point after it. |
| `C-x C-<left>` | In selected window switch to ARGth previous buffer. |
| `C-x C-<right>` | In selected window switch to ARGth next buffer. |
| `C-x C-=` | Adjust the font size in the current buffer by INC steps. |
| `C-x C-@` | Pop off global mark ring and jump to the top location. |
| `C-x C-SPC` | Pop off global mark ring and jump to the top location. |
| `C-x C-b` | Begin using Ibuffer to edit a list of buffers. |
| `C-x C-c` | Quit Emacs (asks to save) |
| `C-x C-d` | Choose a directory and act on it. |
| `C-x C-e` | Evaluate the expression before point |
| `C-x C-f` | Open a file |
| `C-x C-j` | Open Dired at the current file |
| `C-x C-l` | Convert the region to lower case. |
| `C-x C-n` | Set the current horizontal position as a goal column. |
| `C-x C-o` | On blank line, delete all surrounding blank lines, leaving just one. |
| `C-x C-p` | Put mark at end of page, point at beginning. |
| `C-x C-q` | Change whether the current buffer is read-only. |
| `C-x C-r` | Show a dialog to open a recent file. |
| `C-x C-s` | Save the current buffer |
| `C-x C-t` | Exchange current line and previous line, leaving point after both. |
| `C-x C-u` | Convert the region to upper case. |
| `C-x C-v` | Find file FILENAME, select its buffer, kill previous buffer. |
| `C-x C-w` | Save as a new file |
| `C-x C-x` | Put the mark where point is now, and point where the mark is now. |
| `C-x C-z` | Do whatever is right to suspend the current frame. |
| `C-x DEL` | Kill back from point to start of sentence. |
| `C-x J` | Start reading news. |
| `C-x K` | Delete the current file, and kill the buffer. |
| `C-x O` | Select another window in the reverse cyclic ordering of windows. |
| `C-x SPC` | Toggle the region as rectangular. |
| `C-x TAB` | Indent all lines starting in the region. |
| `C-x [` | Move backward to page boundary. |
| `C-x \` | Select and enable a transient input method for the current buffer. |
| `C-x ]` | Move forward to page boundary. |
| `C-x ^` | Make the selected window DELTA lines taller. |
| `C-x _` | Kill other windows and split the current window is on left half of the frame. |
| `C-x `` | Visit next `next-error' message and corresponding source code. |
| `C-x b` | Switch buffer, file, bookmark, ... |
| `C-x d` | Open Dired (file manager) |
| `C-x e` | Call last keyboard macro, ending it first if currently being defined. |
| `C-x f` | Set `fill-column' to specified argument. |
| `C-x g` | Open the Git status buffer |
| `C-x h` | Put point at beginning and mark at end of buffer. |
| `C-x i` | Insert contents of file FILENAME into buffer after point. |
| `C-x j` | Enter Elfeed via `elfeed-entry-point'. |
| `C-x k` | Close the current buffer |
| `C-x l` | Report number of lines on current page, and how many are before or after point. |
| `C-x m` | Start a new Ghostel terminal. |
| `C-x o` | Move to the other window |
| `C-x q` | Query user during kbd macro execution. |
| `C-x s` | Save some modified file-visiting buffers. |
| `C-x u` | Visual undo tree |
| `C-x z` | Repeat most recently executed command. |
| `C-x {` | Make selected window DELTA columns narrower. |
| `C-x |` | Kill other windows and split the current window is on the top half of the frame. |
| `C-x }` | Make selected window DELTA columns wider. |

### `C-h` help menu

| Keys | What it does |
| --- | --- |
| `C-h .` | Display in the echo area `kbd-help' or `help-echo' text at point. |
| `C-h <f1>` | Help command. |
| `C-h <help>` | Help command. |
| `C-h ?` | Help command. |
| `C-h C` | Display information about CODING-SYSTEM. |
| `C-h C-;` | Toggle Iedit mode on current function. |
| `C-h C-\` | Describe input method INPUT-METHOD. |
| `C-h C-a` | Display the *About GNU Emacs* buffer. |
| `C-h C-c` | Display info on how you may redistribute copies of GNU Emacs. |
| `C-h C-d` | Display info on how to debug Emacs problems. |
| `C-h C-e` | Display info on where to get more Emacs packages. |
| `C-h C-f` | Display the Emacs Frequently Asked Questions (FAQ) file. |
| `C-h C-h` | Help command. |
| `C-h C-n` | Display info on recent changes to Emacs. |
| `C-h C-o` | Display info on how to obtain the latest version of GNU Emacs. |
| `C-h C-p` | Display info on known problems with Emacs and possible workarounds. |
| `C-h C-q` | Toggle display of a window showing popular commands and their bindings. |
| `C-h C-s` | Search forward in the `help-for-help' window. |
| `C-h C-t` | Display the Emacs TODO list. |
| `C-h C-w` | Display info on all the kinds of warranty Emacs does NOT have. |
| `C-h F` | Go to the Info node in the Emacs manual for command COMMAND. |
| `C-h I` | Describe input method INPUT-METHOD. |
| `C-h K` | Go to the node in the Emacs manual which describes the command bound to KEY. |
| `C-h L` | Describe how Emacs supports language environment LANGUAGE-NAME. |
| `C-h P` | Display the full documentation of PACKAGE (a symbol). |
| `C-h R` | Display an Info buffer displaying MANUAL. |
| `C-h RET` | Display information on how to buy printed copies of Emacs manuals. |
| `C-h S` | Look up and display documentation of SYMBOL in the relevant Info manual. |
| `C-h a` | Show commands (interactively callable functions) that match PATTERN. |
| `C-h b` | List every key in this buffer |
| `C-h c` | Print the name of the functions KEY-LIST invokes. |
| `C-h d` | Show symbols whose documentation contains matches for PATTERN. |
| `C-h e` | View the log of recent echo-area messages: the `*Messages*' buffer. |
| `C-h f` | Describe a command |
| `C-h g` | Browse online information on the GNU project. |
| `C-h h` | Display the HELLO file, which lists many languages and characters. |
| `C-h i` | Open the Emacs manual |
| `C-h k` | Ask: what does this key do? |
| `C-h l` | Display last few input keystrokes and the commands run. |
| `C-h m` | Describe the current modes and keys |
| `C-h n` | Display info on recent changes to Emacs. |
| `C-h o` | Display the full documentation of SYMBOL. |
| `C-h p` | Find packages matching a given keyword. |
| `C-h q` | Just exit from the Help command's command loop. |
| `C-h r` | Display the Emacs manual in Info mode. |
| `C-h s` | Describe the syntax specifications in the syntax table of BUFFER. |
| `C-h t` | Select the Emacs learn-by-doing tutorial. |
| `C-h u` | Show user options that match PATTERN. |
| `C-h v` | Describe a variable |
| `C-h w` | Print message listing key sequences that invoke the command DEFINITION. |
| `C-h x` | Display the full documentation of COMMAND (a symbol). |
| `C-h z` | Toggle visibility of the last opened popup window. |

## Meow states

### Meow normal

| Keys | What it does |
| --- | --- |
| `'` | Repeat most recently executed command. |
| `+` | Toggle boolean at point, or decrement number by AMOUNT. |
| `,` | Select inner (excluding delimiters) of THING. |
| `-` | Begin a negative numeric argument for the next command. |
| `.` | Select bounds (including delimiters) of THING. |
| `0` | Meow Expand 0 |
| `1` | Meow Expand 1 |
| `2` | Meow Expand 2 |
| `3` | Meow Expand 3 |
| `4` | Meow Expand 4 |
| `5` | Meow Expand 5 |
| `6` | Meow Expand 6 |
| `7` | Meow Expand 7 |
| `8` | Meow Expand 8 |
| `9` | Meow Expand 9 |
| `;` | Reverse the selection direction |
| `=` | Toggle boolean at point, or increment number by AMOUNT. |
| `A` | Open a new line below and type |
| `B` | Select backward to the previous symbol |
| `D` | Backward delete one char. |
| `E` | Select forward to the next symbol |
| `G` | Copy selection to a register |
| `H` | Activate char selection, then move left. |
| `I` | Open a new line above and type |
| `J` | Activate char selection, then move to the next line. |
| `K` | Activate char selection, then move to the previous line. |
| `L` | Activate char selection, then move right. |
| `O` | Select up to the enclosing block |
| `Q` | Jump to a line |
| `R` | Swap selection with register |
| `SPC` | Open the Ctrl keypad |
| `U` | Undo inside the selection |
| `W` | Select the current symbol |
| `X` | Jump to a line |
| `Y` | Sync selection with register |
| `[` | Select to the beginning of THING. |
| `]` | Select to the end of THING. |
| `a` | Start typing after point |
| `b` | Select backward to the previous word |
| `c` | Delete the selection and start typing |
| `d` | Delete the selection without saving |
| `e` | Select forward to the next word |
| `f` | Move to a character (f) |
| `g` | Drop the selection |
| `h` | Select one char left |
| `i` | Start typing before point |
| `j` | Select down a line |
| `k` | Select up a line |
| `l` | Select one char right |
| `m` | Join lines |
| `n` | Search and select matches |
| `o` | Select a bracket block |
| `p` | Paste |
| `q` | Quit current window or buffer. |
| `r` | Replace the selection with the clipboard |
| `s` | Cut the selection |
| `t` | Move just before a character (t) |
| `u` | Undo |
| `v` | Jump to a match in the buffer |
| `w` | Select the current word |
| `x` | Select the current line |
| `y` | Copy the selection |
| `z` | Restore the previous selection |

### Meow motion

| Keys | What it does |
| --- | --- |
| `SPC` | Open the Ctrl keypad |
| `j` | Select down a line |
| `k` | Select up a line |

### Meow insert

| Keys | What it does |
| --- | --- |

## Mode maps

### Magit

| Keys | What it does |
| --- | --- |
| `!` | Run git or another command, or launch a graphical utility. |
| `$` | Display the current repository's process buffer. |
| `%` | Act on a worktree. |
| `'` | Forge: PRs, issues, reviews |
| `+` | Increase the context for diff hunks by COUNT lines. |
| `-` | Decrease the context for diff hunks by COUNT lines. |
| `-` | Begin a negative numeric argument for the next command. |
| `-` | Begin a negative numeric argument for the next command. |
| `0` | Reset context for diff hunks to the default height. |
| `0` | Part of the numeric argument for the next command. |
| `0` | Part of the numeric argument for the next command. |
| `1` | Show surrounding sections on first level. |
| `1` | Part of the numeric argument for the next command. |
| `2` | Show surrounding sections up to second level. |
| `2` | Part of the numeric argument for the next command. |
| `3` | Show surrounding sections up to third level. |
| `3` | Part of the numeric argument for the next command. |
| `4` | Show surrounding sections up to fourth level. |
| `4` | Part of the numeric argument for the next command. |
| `5` | Part of the numeric argument for the next command. |
| `5..9` | Part of the numeric argument for the next command. |
| `6` | Part of the numeric argument for the next command. |
| `7` | Part of the numeric argument for the next command. |
| `8` | Part of the numeric argument for the next command. |
| `9` | Part of the numeric argument for the next command. |
| `:` | Execute COMMAND asynchronously; display output. |
| `>` | Magit Sparse Checkout |
| `>` | Jump to end of buffer |
| `?` | Invoke a Magit command from a list of available commands. |
| `?` | Describe the current modes and keys |
| `A` | Apply or transplant commits. |
| `B` | Narrow in on the commit that introduced a bug. |
| `C` | Clone a repository. |
| `C-<return>` | This is a placeholder command, which may signal an error if called. |
| `C-<tab>` | Cycle visibility of current section and its children. |
| `C-w` | Save the value of the current section for later use. |
| `D` | Change the arguments used for the diff(s) in the current buffer. |
| `DEL` | Update the commit or diff buffer for the thing at point. |
| `DEL` | Scroll text of selected window down ARG lines; or near full screen if no ARG. |
| `E` | Magit Ediff |
| `F` | Pull |
| `G` | Refresh all buffers belonging to the current repository. |
| `H` | Show information about the section at point. |
| `I` | Initialize a Git repository, then show its status. |
| `J` | Display a Magit buffer belonging to the current Git repository. |
| `K` | Untrack the selected FILES or one file read in the minibuffer. |
| `L` | Change the arguments used for the log(s) in the current buffer. |
| `M` | Add, configure or remove a remote. |
| `M-<tab>` | Cycle visibility of diff-related sections in the current buffer. |
| `M-<tab>` | Cycle visibility of current section and its children. |
| `N` | Forge: PRs, issues, reviews |
| `O` | Magit Subtree |
| `P` | Push |
| `Q` | Execute COMMAND asynchronously; display output. |
| `R` | Rename or move FILE to NEWNAME. |
| `RET` | This is a placeholder command, which may signal an error if called. |
| `S` | Stage all modified tracked files |
| `S-SPC` | Update the commit or diff buffer for the thing at point. |
| `S-SPC` | Scroll text of selected window down ARG lines; or near full screen if no ARG. |
| `SPC` | Update the commit or diff buffer for the thing at point. |
| `SPC` | Scroll text of selected window upward ARG lines; or near full screen if no ARG. |
| `T` | Edit notes attached to commits. |
| `TAB` | Toggle visibility of the body of the current section. |
| `U` | Unstage everything |
| `V` | Revert existing commits, with or without creating new commits. |
| `W` | Magit Patch |
| `X` | Reset the `HEAD', index and/or worktree to a previous state. |
| `Y` | Show commits in a branch that are not merged in the upstream branch. |
| `Z` | Act on a worktree. |
| `^` | Move to the beginning of the parent section. |
| `a` | Apply the changes in COMMITS but do not commit them. |
| `b` | Add, configure or remove a branch. |
| `c` | Create a commit |
| `d` | Show changes between different versions. |
| `e` | Magit Ediff Dwim |
| `f` | Fetch from another repository. |
| `g` | Refresh some buffers belonging to the current repository. |
| `g` | Replace current buffer text with the text of the visited file on disk. |
| `h` | Invoke a Magit command from a list of available commands. |
| `h` | Describe the current modes and keys |
| `i` | Magit Gitignore |
| `j` | Show the status of the current Git repository, maybe without refreshing. |
| `k` | This is a placeholder command, which signals an error if called. |
| `l` | Show a commit or reference log. |
| `m` | Merge branches. |
| `n` | Move to the beginning of the next visible section. |
| `o` | Act on a submodule. |
| `p` | Move to the beginning of the current or the previous visible section. |
| `q` | Bury or kill the current buffer. |
| `q` | Quit WINDOW and bury its buffer. |
| `r` | Transplant commits and/or modify existing commits. |
| `s` | Stage the file or hunk at point |
| `t` | Create or delete a tag. |
| `u` | Unstage the file or hunk at point |
| `v` | Revert COMMIT by applying it in reverse to the worktree. |
| `w` | Apply patches received by email. |
| `x` | Reset the `HEAD' and index to COMMIT, and possibly the working tree. |
| `y` | List and compare references in a dedicated buffer. |
| `z` | Stash uncommitted changes. |

### Org

| Keys | What it does |
| --- | --- |
| `C-#` | Rotate the recalculation mark in the first column. |
| `C-'` | Cycle through the files in `org-agenda-files'. |
| `C-,` | Cycle through the files in `org-agenda-files'. |
| `C-<return>` | Insert heading with `org-insert-heading-respect-content' set to t. |
| `C-<return>` | Call the body in the "rect-hydra" hydra. |
| `C-M-S-<left>` | Decrement the number at point. |
| `C-M-S-<right>` | Increment the number at point. |
| `C-S-<down>` | Change timestamps synchronously down in CLOCK log lines. |
| `C-S-<left>` | Switch to previous TODO set. |
| `C-S-<return>` | Call `org-insert-todo-heading', inserting after current subtree. |
| `C-S-<right>` | Switch to next TODO set. |
| `C-S-<up>` | Change timestamps synchronously up in CLOCK log lines. |
| `C-j` | Goto next table row, or insert a newline, maybe indented. |
| `M-<down>` | Move subtree down or move table row down. |
| `M-<left>` | Promote heading, list item at point or move table column left. |
| `M-<right>` | Demote heading, list item at point or move table column right. |
| `M-<up>` | Move subtree up or move table row up. |
| `M-S-<down>` | Drag the line at point down. |
| `M-S-<left>` | Promote subtree or delete table column. |
| `M-S-<return>` | Insert a new heading with the same level and TODO state as current heading. |
| `M-S-<right>` | Demote subtree or insert table column. |
| `M-S-<up>` | Drag the line at point up. |
| `RET` | Goto next table row or insert a newline. |
| `S-<down>` | Act on current element according to context. |
| `S-<left>` | Act on current element according to context. |
| `S-<return>` | Copy the value of the current field one row below. |
| `S-<right>` | Act on the current element according to context. |
| `S-<up>` | Act on current element according to context. |
| `S-RET` | Copy the value of the current field one row below. |
| `S-TAB` | Global visibility cycling or move to previous table field. |
| `TAB` | TAB-action and visibility cycling for Org mode. |
| `s-<f7>` | Start presentation or secondary action. |
| `s-<return>` | Call the body in the "rect-hydra" hydra. |
| `|` | Needed to enforce self-insert under remapping. |

### Dired

| Keys | What it does |
| --- | --- |
| `!` | Run a shell command on marked files |
| `#` | Flag for deletion files whose names suggest they are auto save files. |
| `$` | Hide or unhide the current subdirectory and move to next directory. |
| `&` | Run a shell command COMMAND on the marked files asynchronously. |
| `(` | Toggle visibility of detailed information in current Dired buffer. |
| `)` | Toggle `dired-gitignore-mode'. |
| `+` | Create a directory called DIRECTORY. |
| `-` | Begin a negative numeric argument for the next command. |
| `.` | Flag numerical backups for deletion. |
| `0` | Part of the numeric argument for the next command. |
| `1` | Part of the numeric argument for the next command. |
| `2` | Part of the numeric argument for the next command. |
| `3` | Part of the numeric argument for the next command. |
| `4` | Part of the numeric argument for the next command. |
| `5` | Part of the numeric argument for the next command. |
| `6` | Part of the numeric argument for the next command. |
| `7` | Part of the numeric argument for the next command. |
| `8` | Part of the numeric argument for the next command. |
| `9` | Part of the numeric argument for the next command. |
| `=` | Compare file at point with FILE using `diff'. |
| `>` | Goto ARGth next directory file line. |
| `>` | Jump to end of buffer |
| `?` | Show Dired command summary |
| `?` | Describe the current modes and keys |
| `@` | Visit the file or directory named on this line as the superuser. |
| `A` | Find all matches for REGEXP in all marked files. |
| `B` | Byte compile marked (or next ARG) Emacs Lisp files. |
| `C` | Copy marked files |
| `C-o` | In Dired, display this file or directory in another window. |
| `D` | Delete marked files |
| `DEL` | In Dired, move up lines and remove marks or deletion flags there. |
| `DEL` | Scroll text of selected window down ARG lines; or near full screen if no ARG. |
| `E` | Open all marked (or next ARG) files using an external program. |
| `G` | Change the group of the marked (or next ARG) files. |
| `H` | Add names (hard links) current file or all marked (or next ARG) files. |
| `I` | In Dired, run `info' on this file. |
| `L` | Load the marked (or next ARG) Emacs Lisp files. |
| `M` | Change the mode of the marked (or next ARG) files. |
| `N` | In Dired, run `man' on this file. |
| `O` | Change the owner of the marked (or next ARG) files. |
| `P` | Print the marked (or next ARG) files. |
| `Q` | Replace matches of FROM with TO, in all marked files. |
| `R` | Rename/move marked files |
| `RET` | In Dired, visit the file or directory named on this line. |
| `S` | Sort Dired buffer. |
| `S-SPC` | Move up ARG lines, then position at filename. |
| `S-SPC` | Scroll text of selected window down ARG lines; or near full screen if no ARG. |
| `SPC` | Move down ARG lines, then position at filename. |
| `SPC` | Scroll text of selected window upward ARG lines; or near full screen if no ARG. |
| `T` | Change the timestamp of the marked (or next ARG) files. |
| `U` | Remove all marks from all files in the Dired buffer. |
| `W` | In Dired, ask a WWW browser to display the file named on this line. |
| `X` | Run a shell command on marked files |
| `Y` | Relative symlink all marked (or next ARG) files into a directory. |
| `Z` | Compress marked files |
| `^` | Go to parent directory |
| `a` | In Dired, visit file or directory on current line via `find-alternate-file'. |
| `c` | Compress selected files and directories to an archive. |
| `d` | In Dired, flag the current line's file for deletion. |
| `e..f` | In Dired, visit the file or directory named on this line. |
| `g` | Replace current buffer text with the text of the visited file on disk. |
| `g` | Replace current buffer text with the text of the visited file on disk. |
| `h` | Describe the current modes and keys |
| `i` | Insert this subdirectory into the same Dired buffer. |
| `j` | Go to line describing file FILE in this Dired buffer. |
| `k` | Remove all marked lines, or the next ARG lines. |
| `l` | Redisplay all marked (or next ARG) files. |
| `m` | Mark the file at point in the Dired buffer. |
| `n` | Move down ARG lines, then position at filename. |
| `o` | In Dired, visit this file or directory in another window. |
| `p` | Move up ARG lines, then position at filename. |
| `q` | Quit WINDOW and bury its buffer. |
| `s` | Toggle sorting by date, and refresh the Dired buffer. |
| `t` | Invert marks |
| `u` | Unmark the file at point in the Dired buffer. |
| `v` | In Dired, examine a file in view mode, returning to Dired when done. |
| `w` | Copy names of marked (or next ARG) files into the kill ring. |
| `x` | In Dired, delete the files flagged for deletion. |
| `y` | Print the type of FILE, according to the `file' command. |
| `~` | Flag all backup files (names ending with `~') for deletion. |

## Discovery

- Global-only cheat sheet (no mode keys): `KEYMAP.global.md`.
- Mode-only cheat sheet (org, dired, magit, …): `KEYMAP.modes.md`.
- `C-h k` then a key: full documentation for that flow.
- `C-h b`: every binding in the current buffer.
- `C-c K`: searchable binding list for the current buffer.
- `SPC ?`: Meow cheat sheet.
- Exhaustive 8-context dump: `KEYMAP.full.md` (792 KB).
- Regenerate this file: `emacsclient --eval '(load "scripts/dump-keymap.el")'`.
