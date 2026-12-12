# Emacs keymap — complete cheat sheet

Global keys, minibuffer/Vertico, Meow states and every mode this
config uses. Each row names the command and what it actually
opens. Verified against the running Emacs 31.1 daemon on
2026-12-12; regenerate the raw data with the commands at the end.

## How to read it

| Notation | Meaning |
| --- | --- |
| `C-x` | hold Ctrl, press x |
| `M-x` | hold Alt/Option, press x (`ESC x` works too) |
| `C-x C-f` | press `C-x`, release, then `C-f` |
| `SPC x f` | Meow keypad: `SPC`, then `x` = `C-x`, then `f` = `C-f` |
| `SPC x SPC b` | the extra `SPC` is literal, so this is `C-x b` |
| `SPC f` | not `C-x`: keypad leader dispatch is `C-c`, so this is `C-c f` |
| `g` | in Meow normal state, cancel selection |

A prefix key only opens a menu; tables always show the full flow.
`SPC x` and `SPC <other-key>` differ: `x`, `c`, `h` are keypad
start keys for `C-x`, `C-c`, `C-h`; everything else is `C-c <key>`.

## Files and buffers

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-x C-f` | `find-file` | Vertico |
| `C-x C-s` | `save-buffer` | Save |
| `C-x C-w` | `write-file` | Vertico |
| `C-x s` | `save-some-buffers` | Save prompts |
| `C-x C-c` | `save-buffers-kill-terminal` | Save + quit |
| `C-x b` | `consult-buffer` | Vertico |
| `C-x C-b` | `ibuffer` | Ibuffer buffer |
| `C-x k` | `kill-buffer` | Current buffer |
| `C-x C-r` | `consult-recent-file` | Vertico |
| `C-x C-v` | `find-alternate-file` | Vertico |
| `C-x C-d` | `consult-dir` | Vertico |
| `C-x i` | `insert-file` | Vertico |
| `C-x d` | `dired` | Dired |
| `C-x C-j` | `dired-jump` | Dired |
| `C-x C-q` | `read-only-mode` | Current buffer |
| `C-x #` | `server-edit` | Current buffer |

## Editing

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-k` | `kill-line` | Current buffer |
| `C-w` | `kill-region` | Current buffer |
| `M-w` | `easy-kill` | Current buffer |
| `C-y` | `yank` | Current buffer |
| `C-/` | `undo` | Current buffer |
| `C-M-_` | `undo-redo` | Current buffer |
| `C-?` | `undo-redo` | Current buffer |
| `C-x u` | `vundo` | vundo buffer |
| `C-x C-;` | `comment-line` | Current buffer |
| `M-;` | `comment-dwim` | Current buffer |
| `C-x TAB` | `indent-rigidly` | Current buffer |
| `C-x h` | `mark-whole-buffer` | Current buffer |
| `C-x SPC` | `rectangle-mark-mode` | Current buffer |
| `C-x C-x` | `exchange-point-and-mark` | Current buffer |
| `C-t` | `transpose-chars` | Current buffer |
| `C-o` | `open-line` | Current buffer |
| `C-x C-o` | `delete-blank-lines` | Current buffer |
| <code>M-\</code> | `delete-horizontal-space` | Current buffer |
| `M-^` | `delete-indentation` | Current buffer |
| `C-x C-l` | `downcase-region` | Current buffer |
| `C-x C-u` | `upcase-region` | Current buffer |
| `C-x C-t` | `transpose-lines` | Current buffer |

## Moving and marking

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-a` | `mwim-beginning` | Current buffer |
| `C-e` | `mwim-end` | Current buffer |
| `C-f` | `forward-char` | Current buffer |
| `C-b` | `backward-char` | Current buffer |
| `C-n` | `next-line` | Current buffer |
| `C-p` | `previous-line` | Current buffer |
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
| `C-SPC` | `smart-region` | Current buffer |

## Search and replace

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-r` | `isearch-backward` | Current buffer |
| `C-M-s` | `isearch-forward-regexp` | Current buffer |
| `C-M-r` | `isearch-backward-regexp` | Current buffer |
| `M-s l` | `consult-line` | Vertico |
| `M-s .` | `isearch-forward-symbol-at-point` | Current buffer |
| `M-s o` | `occur` | Occur buffer |
| `M-%` | `anzu-query-replace` | Current buffer |
| `C-M-%` | `anzu-query-replace-regexp` | Current buffer |
| `C-c q` | `vr/query-replace` | Current buffer |
| `C-c r` | `consult-ripgrep` | Vertico + rg |
| `C-x p g` | `project-find-regexp` | Vertico |
| `C-x p r` | `project-query-replace-regexp` | Vertico |

## Jump and lookup

| Keys | Command | Really opens |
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

## Windows and frames

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-x o` | `ace-window` | Window layout |
| `C-x 0` | `delete-window` | Current buffer |
| `C-x 1` | `delete-other-windows` | Current buffer |
| `C-x 2` | `split-window-below` | Window layout |
| `C-x 3` | `split-window-right` | Window layout |
| `C-x O` | `other-window-backward` | Window layout |
| `C-x w 2` | `split-root-window-below` | Window layout |
| `C-x w 3` | `split-root-window-right` | Window layout |
| `C-x +` | `balance-windows` | Window layout |
| `C-x ^` | `enlarge-window` | Window layout |
| `C-x }` | `enlarge-window-horizontally` | Window layout |
| `C-x {` | `shrink-window-horizontally` | Window layout |
| `C-x -` | `shrink-window-if-larger-than-buffer` | Window layout |
| `C-x w -` | `fit-window-to-buffer` | Window layout |
| `C-x w q` | `quit-window` | Current buffer |
| `C-x 4 f` | `find-file-other-window` | Current buffer |
| `C-x 4 b` | `consult-buffer-other-window` | Vertico |
| `C-x 4 d` | `dired-other-window` | Dired |
| `C-x 5 2` | `make-frame-command` | Frame |
| `C-x 5 o` | `other-frame` | Frame |
| `C-x 5 0` | `delete-frame` | Current buffer |
| `C-x 5 1` | `delete-other-frames` | Current buffer |
| `C-x t 2` | `tab-new` | Current buffer |
| `C-x t o` | `tab-next` | Current buffer |
| `C-x t 0` | `tab-close` | Current buffer |

## Projects and version control

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-x p f` | `project-find-file` | Vertico |
| `C-x p g` | `project-find-regexp` | Vertico |
| `C-x p r` | `project-query-replace-regexp` | Vertico |
| `C-x p p` | `project-switch-project` | Vertico |
| `C-x p d` | `project-find-dir` | Vertico |
| `C-x p b` | `consult-project-buffer` | Vertico |
| `C-x p c` | `project-compile` | Current buffer |
| `C-x p e` | `project-eshell` | Current buffer |
| `C-x p s` | `project-shell` | Current buffer |
| `C-x p k` | `project-kill-buffers` | Current buffer |
| `C-x p v` | `project-vc-dir` | Current buffer |
| `C-x g` | `magit-status` | Magit |
| `C-x ESC g` | `magit-dispatch` | Magit |
| `C-x v v` | `vc-next-action` | Current buffer |
| `C-x v =` | `vc-diff` | Current buffer |
| `C-x v l` | `vc-print-log` | Current buffer |
| `C-x v u` | `vc-revert` | Current buffer |
| `C-x v d` | `vc-dir` | Current buffer |
| `C-x v g` | `vc-annotate` | Current buffer |
| `C-x v ~` | `vc-revision-other-window` | Current buffer |

## Help

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-h k` | `helpful-key` | Helpful buffer |
| `C-h f` | `helpful-callable` | Helpful buffer |
| `C-h v` | `helpful-variable` | Helpful buffer |
| `C-h o` | `helpful-symbol` | Helpful buffer |
| `C-h b` | `embark-bindings` | Embark collect buffer |
| `C-h m` | `describe-mode` | Help/Info buffer |
| `C-h w` | `where-is` | Current buffer |
| `C-h a` | `apropos-command` | Current buffer |
| `C-h l` | `view-lossage` | Current buffer |
| `C-h .` | `display-local-help` | Current buffer |
| `C-h e` | `view-echo-area-messages` | Current buffer |
| `C-h i` | `info` | Help/Info buffer |
| `C-h r` | `info-emacs-manual` | Current buffer |
| `C-h t` | `help-with-tutorial` | Help/Info buffer |
| `C-h ?` | `help-for-help` | Help/Info buffer |
| `C-h C-h` | `help-for-help` | Help/Info buffer |

## Config menus (C-c)

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-c K` | `key-assist` | Key list buffer |
| `C-c C-l` | `reload-init-file` | Current buffer |
| `C-c f` | `flymake-show-buffer-diagnostics` | Current buffer |
| `C-c s` | `rg-menu` | Ripgrep menu |
| `C-c g` | `gt-translate` | Current buffer |
| `C-c m` | `multiple-cursors-hydra/body` | Current buffer |
| `C-c C-<` | `mc/mark-all-like-this` | Current buffer |
| `C-c w` | `ace-window-hydra/body` | Window layout |
| `C-c x` | `quickrun` | Compilation buffer |
| `C-c T` | `consult-theme` | Vertico |
| `C-c k` | `browse-kill-ring` | Current buffer |
| `C-c h` | `consult-history` | Vertico |
| `C-c i` | `consult-info` | Vertico |
| `C-c ESC g` | `magit-file-dispatch` | Magit |
| `C-c ESC x` | `consult-mode-command` | Vertico |
| `C-c l o` | `link-hint-open-link` | Current buffer |
| `C-c l c` | `link-hint-copy-link` | Current buffer |
| `C-c A a` | `agent-shell` | Comint buffer |
| `C-c A A` | `agent-shell-dashboard` | Agent dashboard |
| `C-c A e` | `ellama-chat` | LLM chat buffer |
| `C-c A g` | `magit-gptcommit-generate` | Commit message buffer |
| `C-c A i` | `ellama-code-improve` | LLM chat buffer |
| `C-c A k` | `ellama-ask-about` | LLM chat buffer |
| `C-c A m` | `ellama-select-model` | LLM chat buffer |
| `C-c A s` | `ellama-summarize` | LLM chat buffer |
| `C-c A t` | `tabby-menu` | Tabby menu/completion |
| `C-c v r f` | `rotate-text` | Current buffer |
| `C-c v r b` | `rotate-text-backward` | Current buffer |
| `C-c v i a` | `string-inflection-camelcase` | Current buffer |
| `C-c v i l` | `string-inflection-lower-camelcase` | Current buffer |
| `C-c v i s` | `string-inflection-underscore` | Current buffer |
| `C-c v i k` | `string-inflection-kebab-case` | Current buffer |
| `C-c v i u` | `string-inflection-upcase` | Current buffer |
| `C-c v i t` | `string-inflection-capitalize` | Current buffer |
| `C-c v i c` | `string-inflection-cycle` | Current buffer |
| `C-c o a` | `org-agenda` | Agenda buffer |
| `C-c o b` | `org-switchb` | Org buffer |
| `C-c o x` | `org-capture` | Org buffer |
| `C-c n f` | `org-roam-node-find` | Org-roam buffer |
| `C-c n c` | `org-roam-capture` | Org-roam buffer |
| `C-c n i` | `org-roam-node-insert` | Org-roam buffer |
| `C-c n g` | `org-roam-graph` | Org-roam buffer |
| `C-c n u` | `org-roam-ui-mode` | Org-roam buffer |
| `C-c n l` | `org-roam-buffer-toggle` | Org-roam buffer |
| `C-c n j` | `org-roam-dailies-capture-today` | Org-roam buffer |

## Macros and registers

| Keys | Command | Really opens |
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

## Shell, eval, misc

| Keys | Command | Really opens |
| --- | --- | --- |
| `M-x` | `execute-extended-command` | Vertico |
| `M-:` | `eval-expression` | Echo area |
| `C-x C-e` | `eval-last-sexp` | Echo area |
| `M-!` | `shell-command` | Shell output buffer |
| `M-&` | `async-shell-command` | Shell output buffer |
| `M-=` | `count-words-region` | Current buffer |
| `M-$` | `ispell-word` | Current buffer |
| `C-x ESC ESC` | `repeat-complex-command` | Current buffer |
| `C-x z` | `repeat` | Repeat last command |
| `C-x =` | `what-cursor-position` | Current buffer |
| `C-x *` | `calc-dispatch` | Current buffer |
| `C-x C-z` | `suspend-frame` | Current buffer |
| `C-x f` | `set-fill-column` | Current buffer |
| `C-x ;` | `comment-set-column` | Current buffer |
| `C-x C-0` | `text-scale-adjust` | Current buffer |
| `C-x C-+` | `text-scale-adjust` | Current buffer |
| `C-x C--` | `text-scale-adjust` | Current buffer |

## Minibuffer (Vertico, find-file prompt)

`C-x C-f`, `C-x b`, `C-c r` and friends all land here.

| Keys | Command | Really opens |
| --- | --- | --- |
| `RET` | `vertico-directory-enter` | Enter folder / accept file |
| `C-j` | `vertico-exit` | Accept candidate; folder → Dired |
| `TAB` | `vertico-insert` | Insert candidate into prompt |
| `C-n / C-p` | `vertico-next / vertico-previous` | Next / previous candidate |
| `C-v / M-v` | `vertico-scroll-up / vertico-scroll-down` | Scroll candidates |
| `M-n / M-p` | `next-history-element / previous-history-element` | Prompt history |
| `M-r / M-s` | `consult-history` | Search prompt history |
| `M-.` | `my/embark-preview` | Preview candidate |
| `DEL` | `vertico-directory-delete-char` | Delete character |
| `M-DEL` | `vertico-directory-delete-word` | Delete path element |
| `M-RET` | `vertico-exit-input` | Accept typed input, not candidate |
| `C-x <up> / C-x <down>` | `minibuffer-complete-history / defaults` | Fill from earlier input |
| `C-g` | `minibuffer-keyboard-quit` | Abort |
| `C-w / C-y` | `kill-region / yank` | Edit prompt text |
| `SPC / ?` | `self-insert-command` | Literal space / question mark |
| `M-<` | `minibuffer-beginning-of-buffer` | Start of prompt |

## Meow normal state

| Keys | Command | Really opens |
| --- | --- | --- |
| `0` | `meow-expand-0` | Selection/state |
| `1` | `meow-expand-1` | Selection/state |
| `2` | `meow-expand-2` | Selection/state |
| `3` | `meow-expand-3` | Selection/state |
| `4` | `meow-expand-4` | Selection/state |
| `5` | `meow-expand-5` | Selection/state |
| `6` | `meow-expand-6` | Selection/state |
| `7` | `meow-expand-7` | Selection/state |
| `8` | `meow-expand-8` | Selection/state |
| `9` | `meow-expand-9` | Selection/state |
| `-` | `negative-argument` | Current buffer |
| `;` | `meow-reverse` | Selection/state |
| `,` | `meow-inner-of-thing` | Selection/state |
| `.` | `meow-bounds-of-thing` | Selection/state |
| `[` | `meow-beginning-of-thing` | Selection/state |
| `]` | `meow-end-of-thing` | Selection/state |
| `a` | `meow-append` | Insert mode |
| `A` | `meow-open-below` | Selection/state |
| `b` | `meow-back-word` | Current buffer |
| `B` | `meow-back-symbol` | Current buffer |
| `c` | `meow-change` | Selection/state |
| `d` | `meow-delete` | Delete text |
| `D` | `meow-backward-delete` | Delete text |
| `e` | `meow-next-word` | Selection/state |
| `E` | `meow-next-symbol` | Selection/state |
| `f` | `meow-find` | Selection/state |
| `g` | `meow-cancel-selection` | Cancel selection |
| `G` | `meow-grab` | Selection/state |
| `h` | `meow-left` | Selection/state |
| `H` | `meow-left-expand` | Selection/state |
| `i` | `meow-insert` | Insert mode |
| `I` | `meow-open-above` | Selection/state |
| `j` | `meow-next` | Selection/state |
| `J` | `meow-next-expand` | Selection/state |
| `k` | `meow-prev` | Selection/state |
| `K` | `meow-prev-expand` | Selection/state |
| `l` | `meow-right` | Selection/state |
| `L` | `meow-right-expand` | Selection/state |
| `m` | `meow-join` | Selection/state |
| `n` | `meow-search` | Selection/state |
| `o` | `meow-block` | Selection/state |
| `O` | `meow-to-block` | Selection/state |
| `p` | `meow-yank` | Insert text |
| `q` | `meow-quit` | Current buffer |
| `Q` | `meow-goto-line` | Selection/state |
| `r` | `meow-replace` | Selection/state |
| `R` | `meow-swap-grab` | Selection/state |
| `s` | `meow-kill` | Kill ring |
| `S` | `+meow-delete-selection` | Current buffer |
| `t` | `meow-till` | Selection/state |
| `u` | `meow-undo` | Undo |
| `U` | `meow-undo-in-selection` | Undo |
| `v` | `meow-visit` | Selection/state |
| `w` | `meow-mark-word` | Selection/state |
| `W` | `meow-mark-symbol` | Selection/state |
| `x` | `meow-line` | Selection/state |
| `X` | `meow-goto-line` | Selection/state |
| `y` | `meow-save` | Kill ring |
| `Y` | `meow-sync-grab` | Selection/state |
| `z` | `meow-pop-selection` | Selection/state |
| `'` | `repeat` | Repeat last command |
| `=` | `+my/toggle-bool-or-inc` | Current buffer |
| `+` | `+my/toggle-bool-or-dec` | Current buffer |
| `SPC` | `meow-keypad` | Keypad |

## Meow motion state

| Keys | Command | Really opens |
| --- | --- | --- |
| `j` | `meow-next` | Selection/state |
| `k` | `meow-prev` | Selection/state |
| `SPC` | `meow-keypad` | Keypad |

## Org

| Keys | Command | Really opens |
| --- | --- | --- |
| `TAB` | `org-cycle` | Org buffer |
| `S-TAB` | `org-shifttab` | Org buffer |
| `M-RET` | `org-meta-return` | Org buffer |
| `M-S-RET` | `org-insert-todo-heading` | Org buffer |
| `C-c C-t` | `org-todo` | Org buffer |
| `C-c C-s` | `org-schedule` | Org buffer |
| `C-c C-d` | `org-deadline` | Org buffer |
| `C-c C-q` | `org-set-tags-command` | Org buffer |
| `C-c C-w` | `org-refile` | Org buffer |
| `C-c C-c` | `org-ctrl-c-ctrl-c` | Org buffer |
| `C-c C-o` | `org-open-at-point` | Org buffer |
| `C-c C-l` | `org-insert-link` | Org buffer |
| `C-c C-e` | `org-export-dispatch` | Org buffer |
| `C-c '` | `org-edit-special` | Org buffer |
| `C-c C-,` | `org-insert-structure-template` | Org buffer |
| `C-c C-k` | `org-kill-note-or-show-branches` | Org buffer |
| `C-c C-r` | `org-fold-reveal` | Org buffer |
| `C-c /` | `org-sparse-tree` | Org buffer |
| <code>C-c \</code> | `org-match-sparse-tree` | Org buffer |
| `C-c .` | `org-timestamp` | Org buffer |
| `C-c !` | `org-timestamp-inactive` | Org buffer |
| `C-c C-x C-v` | `org-link-preview` | Org buffer |
| `C-c C-x C-l` | `org-latex-preview` | Org buffer |
| `C-c C-x b` | `org-tree-to-indirect-buffer` | Org buffer |
| `C-c $` | `org-archive-subtree` | Org buffer |
| `C-c C-x a` | `org-toggle-archive-tag` | Org buffer |
| `C-c C-x A` | `org-archive-to-archive-sibling` | Org buffer |
| `C-c C-x TAB` | `org-clock-in` | Org buffer |
| `C-c C-x C-o` | `org-clock-out` | Org buffer |
| `C-c C-x C-j` | `org-clock-goto` | Org buffer |
| `C-c C-x C-w` | `org-cut-special` | Org buffer |
| `C-c C-x C-y` | `org-paste-special` | Org buffer |
| `C-c C-v t` | `org-babel-tangle` | Org buffer |
| `C-c C-v e` | `org-babel-execute-maybe` | Org buffer |
| `C-c C-v b` | `org-babel-execute-buffer` | Org buffer |
| `C-c C-v s` | `org-babel-execute-subtree` | Org buffer |
| `C-c C-v n` | `org-babel-next-src-block` | Org buffer |
| `C-c C-v p` | `org-babel-previous-src-block` | Org buffer |
| `C-c C-v g` | `org-babel-goto-named-src-block` | Org buffer |
| <code>C-c |</code> | `org-table-create-or-convert-from-region` | Org buffer |
| `C-c =` | `org-table-eval-formula` | Org buffer |
| `C-c +` | `org-table-sum` | Org buffer |
| `C-c C-x C-n` | `org-next-link` | Org buffer |
| `C-c C-x C-p` | `org-previous-link` | Org buffer |

## Org agenda

| Keys | Command | Really opens |
| --- | --- | --- |
| `.` | `org-agenda-goto-today` | Agenda buffer |
| `j` | `org-agenda-goto-date` | Agenda buffer |
| `d` | `org-agenda-day-view` | Agenda buffer |
| `w` | `org-agenda-week-view` | Agenda buffer |
| `y` | `org-agenda-year-view` | Agenda buffer |
| `b` | `org-agenda-earlier` | Agenda buffer |
| `f` | `org-agenda-later` | Agenda buffer |
| `RET` | `org-agenda-switch-to` | Agenda buffer |
| `TAB` | `org-agenda-goto` | Agenda buffer |
| `SPC` | `org-agenda-show-and-scroll-up` | Agenda buffer |
| `t` | `org-agenda-todo` | Agenda buffer |
| `,` | `org-agenda-priority` | Agenda buffer |
| `:` | `org-agenda-set-tags` | Agenda buffer |
| `C-c C-s` | `org-agenda-schedule` | Agenda buffer |
| `C-c C-d` | `org-agenda-deadline` | Agenda buffer |
| `C-c C-w` | `org-agenda-refile` | Agenda buffer |
| `m` | `org-agenda-bulk-mark` | Agenda buffer |
| `u` | `org-agenda-bulk-unmark` | Agenda buffer |
| `U` | `org-agenda-bulk-unmark-all` | Agenda buffer |
| `%` | `org-agenda-bulk-mark-regexp` | Agenda buffer |
| `*` | `org-agenda-bulk-mark-all` | Agenda buffer |
| `B` | `org-agenda-bulk-action` | Agenda buffer |
| `a` | `org-agenda-archive-default-with-confirmation` | Agenda buffer |
| `$` | `org-agenda-archive` | Agenda buffer |
| `z` | `org-agenda-add-note` | Agenda buffer |
| `C-c C-x TAB` | `org-agenda-clock-in` | Agenda buffer |
| `C-c C-x C-o` | `org-agenda-clock-out` | Agenda buffer |
| `g` | `org-agenda-redo-all` | Agenda buffer |
| `r` | `org-agenda-redo` | Agenda buffer |
| `F` | `org-agenda-follow-mode` | Agenda buffer |
| `v` | `org-agenda-view-mode-dispatch` | Agenda buffer |
| `q` | `org-agenda-quit` | Agenda buffer |

## Dired

| Keys | Command | Really opens |
| --- | --- | --- |
| `RET` | `dired-find-file` | Dired |
| `o` | `dired-find-file-other-window` | Dired |
| `C-o` | `dired-display-file` | Dired |
| `a` | `dired-find-alternate-file` | Dired |
| `v` | `dired-view-file` | Dired |
| `E` | `dired-do-open` | Dired |
| `W` | `browse-url-of-dired-file` | Current buffer |
| `I` | `dired-do-info` | Dired |
| `q` | `quit-window` | Current buffer |
| `n` | `dired-next-line` | Dired |
| `p` | `dired-previous-line` | Dired |
| `SPC` | `scroll-up-command` | Current buffer |
| `S-SPC` | `scroll-down-command` | Current buffer |
| `^` | `dired-up-directory` | Dired |
| `i` | `dired-maybe-insert-subdir` | Dired |
| `M-C-n` | `dired-next-subdir` | Dired |
| `M-C-p` | `dired-prev-subdir` | Dired |
| `M-C-u` | `dired-tree-up` | Dired |
| `M-C-d` | `dired-tree-down` | Dired |
| `M-{` | `dired-prev-marked-file` | Dired |
| `M-}` | `dired-next-marked-file` | Dired |
| `g` | `revert-buffer` | Redisplay |
| `s` | `dired-sort-toggle-or-edit` | Dired |
| `l` | `dired-do-redisplay` | Dired |
| `k` | `dired-do-kill-lines` | Dired |
| `m` | `dired-mark` | Dired |
| `u` | `dired-unmark` | Dired |
| `DEL` | `scroll-down-command` | Current buffer |
| `t` | `dired-toggle-marks` | Dired |
| `* t` | `dired-toggle-marks` | Dired |
| `* s` | `dired-mark-subdir-files` | Dired |
| `* /` | `dired-mark-directories` | Dired |
| `* *` | `dired-mark-executables` | Dired |
| `* @` | `dired-mark-symlinks` | Dired |
| `% m` | `dired-mark-files-regexp` | Dired |
| `U` | `dired-unmark-all-marks` | Dired |
| `* !` | `dired-unmark-all-marks` | Dired |
| `* N` | `dired-number-of-marked-files` | Dired |
| `C` | `dired-do-copy` | Dired |
| `R` | `dired-do-rename` | Dired |
| `D` | `dired-do-delete` | Dired |
| `d` | `dired-flag-file-deletion` | Dired |
| `x` | `dired-do-flagged-delete` | Dired |
| `+` | `dired-create-directory` | Dired |
| `Z` | `dired-do-compress` | Dired |
| `c` | `dired-do-compress-to` | Dired |
| `T` | `dired-do-touch` | Dired |
| `M` | `dired-do-chmod` | Dired |
| `G` | `dired-do-chgrp` | Dired |
| `O` | `dired-do-chown` | Dired |
| `H` | `dired-do-hardlink` | Dired |
| `Y` | `dired-do-relsymlink` | Dired |
| `% C` | `dired-do-copy-regexp` | Dired |
| `% R` | `dired-do-rename-regexp` | Dired |
| `% H` | `dired-do-hardlink-regexp` | Dired |
| `% Y` | `dired-do-relsymlink-regexp` | Dired |
| `!` | `dired-do-shell-command` | Dired |
| `&` | `dired-do-async-shell-command` | Dired |
| `X` | `dired-do-shell-command` | Dired |
| `A` | `dired-do-find-regexp` | Dired |
| `Q` | `dired-do-find-regexp-and-replace` | Dired |
| `w` | `dired-copy-filename-as-kill` | Dired |
| `y` | `dired-show-file-type` | Dired |
| `=` | `dired-diff` | Dired |
| `B` | `dired-do-byte-compile` | Dired |
| `L` | `dired-do-load` | Dired |
| `P` | `dired-do-print` | Dired |
| `.` | `dired-clean-directory` | Dired |
| `#` | `dired-flag-auto-save-files` | Dired |
| `~` | `dired-flag-backup-files` | Dired |
| `(` | `dired-hide-details-mode` | Dired |
| `$` | `dired-hide-subdir` | Dired |
| `M-$` | `dired-hide-all` | Dired |
| `)` | `dired-gitignore-mode` | Dired |
| `C-c C-p` | `wdired-change-to-wdired-mode` | Current buffer |
| `C-c C-r` | `dired-rsync` | Dired |

## Magit

| Keys | Command | Really opens |
| --- | --- | --- |
| `TAB` | `magit-section-toggle` | Magit |
| `RET` | `magit-visit-thing` | Magit |
| `g` | `magit-refresh` | Magit |
| `G` | `magit-refresh-all` | Magit |
| `s` | `magit-stage-files` | Magit |
| `S` | `magit-stage-modified` | Magit |
| `u` | `magit-unstage-files` | Magit |
| `U` | `magit-unstage-all` | Magit |
| `c` | `magit-commit` | Magit |
| `d` | `magit-diff` | Magit |
| `l` | `magit-log` | Magit |
| `L` | `magit-log-refresh` | Magit |
| `f` | `magit-fetch` | Magit |
| `F` | `magit-pull` | Magit |
| `P` | `magit-push` | Magit |
| `b` | `magit-branch` | Magit |
| `m` | `magit-merge` | Magit |
| `r` | `magit-rebase` | Magit |
| `z` | `magit-stash` | Magit |
| `t` | `magit-tag` | Magit |
| `A` | `magit-cherry-pick` | Magit |
| `a` | `magit-cherry-apply` | Magit |
| `X` | `magit-reset` | Magit |
| `V` | `magit-revert` | Magit |
| `w` | `magit-am` | Magit |
| `W` | `magit-patch` | Magit |
| `!` | `magit-run` | Magit |
| `:` | `magit-git-command` | Magit |
| `e` | `magit-ediff-dwim` | Magit |
| `E` | `magit-ediff` | Magit |
| `y` | `magit-show-refs` | Magit |
| `i` | `magit-gitignore` | Magit |
| `C-c C-o` | `magit-browse-thing` | Magit |
| `C-c C-w` | `magit-copy-thing` | Magit |
| `n` | `magit-section-forward` | Magit |
| `p` | `magit-section-backward` | Magit |
| `M-n` | `magit-section-forward-sibling` | Magit |
| `M-p` | `magit-section-backward-sibling` | Magit |
| `^` | `magit-section-up` | Magit |
| `1` | `magit-section-show-level-1` | Magit |
| `2` | `magit-section-show-level-2` | Magit |
| `3` | `magit-section-show-level-3` | Magit |
| `4` | `magit-section-show-level-4` | Magit |
| `q` | `magit-mode-bury-buffer` | Magit |
| `h` | `magit-dispatch` | Magit |
| `?` | `magit-dispatch` | Magit |

## Markdown

| Keys | Command | Really opens |
| --- | --- | --- |
| `TAB` | `markdown-cycle` | Current buffer |
| `C-c C-s b` | `markdown-insert-bold` | Current buffer |
| `C-c C-s i` | `markdown-insert-italic` | Current buffer |
| `C-c C-s s` | `markdown-insert-strike-through` | Current buffer |
| `C-c C-s l` | `markdown-insert-link` | Current buffer |
| `C-c C-s f` | `markdown-insert-footnote` | Current buffer |
| `C-c C-s h` | `markdown-insert-header-dwim` | Current buffer |
| `C-c C-s 1` | `markdown-insert-header-atx-1` | Current buffer |
| `C-c C-s 2` | `markdown-insert-header-atx-2` | Current buffer |
| `C-c C-s 3` | `markdown-insert-header-atx-3` | Current buffer |
| `C-c C-s 4` | `markdown-insert-header-atx-4` | Current buffer |
| `C-c C-s 5` | `markdown-insert-header-atx-5` | Current buffer |
| `C-c C-s 6` | `markdown-insert-header-atx-6` | Current buffer |
| `C-c C-s t` | `markdown-insert-table` | Current buffer |
| `C-c C-s C` | `markdown-insert-gfm-code-block` | Current buffer |
| `C-c C-s q` | `markdown-insert-blockquote` | Current buffer |
| `C-c C-s p` | `markdown-insert-pre` | Current buffer |
| `C-c C-s [` | `markdown-insert-gfm-checkbox` | Current buffer |
| `C-c C-x C-x` | `markdown-toggle-gfm-checkbox` | Current buffer |
| `C-c C-x TAB` | `markdown-toggle-inline-images` | Current buffer |
| `C-c C-x l` | `markdown-promote` | Current buffer |
| `C-c C-c p` | `markdown-preview` | Current buffer |
| `C-c C-c v` | `markdown-export-and-preview` | Current buffer |
| `C-c C-c e` | `markdown-export` | Current buffer |
| `C-c C-c l` | `markdown-live-preview-mode` | Current buffer |
| `C-c C-c r` | `markdown-toc-generate-or-refresh-toc` | Current buffer |
| <code>C-c C-c |</code> | `markdown-table-convert-region` | Current buffer |
| `C-c '` | `markdown-edit-code-block` | Current buffer |
| `C-c C-o` | `markdown-follow-thing-at-point` | Current buffer |
| `C-x n s` | `markdown-narrow-to-subtree` | Current buffer |

## Emacs Lisp / prog

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-c C-e` | `elisp-eval-region-or-buffer` | Current buffer |
| `C-c C-b` | `elisp-byte-compile-buffer` | Current buffer |
| `C-c C-f` | `elisp-byte-compile-file` | Current buffer |
| `C-c C-d` | `helpful-at-point` | Helpful buffer |
| `M-C-x` | `eval-defun` | Echo area |
| `C-c e` | `macrostep-expand` | Current buffer |
| `M-C-q` | `prog-indent-sexp` | Current buffer |
| `M-q` | `prog-fill-reindent-defun` | Current buffer |

## Git commit message

| Keys | Command | Really opens |
| --- | --- | --- |
| `C-c C-g` | `magit-gptcommit-commit-accept` | Commit message buffer |
| `C-c C-a` | `git-commit-ack` | Current buffer |
| `C-c C-s` | `git-commit-signoff` | Current buffer |
| `C-c C-t` | `git-commit-test` | Current buffer |
| `C-c C-r` | `git-commit-review` | Current buffer |
| `C-c C-o` | `git-commit-cc` | Current buffer |
| `C-c C-p` | `git-commit-reported` | Current buffer |
| `C-c TAB` | `git-commit-insert-trailer` | Current buffer |
| `M-n` | `git-commit-next-message` | Current buffer |
| `M-p` | `git-commit-prev-message` | Current buffer |

## Help buffers

| Keys | Command | Really opens |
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

## Info

| Keys | Command | Really opens |
| --- | --- | --- |
| `RET` | `Info-follow-nearest-node` | Help/Info buffer |
| `TAB` | `Info-next-reference` | Help/Info buffer |
| `M-TAB` | `Info-prev-reference` | Help/Info buffer |
| `n` | `Info-next` | Help/Info buffer |
| `p` | `Info-prev` | Help/Info buffer |
| `u` | `Info-up` | Help/Info buffer |
| `l` | `Info-history-back` | Help/Info buffer |
| `r` | `Info-history-forward` | Help/Info buffer |
| `m` | `Info-menu` | Help/Info buffer |
| `g` | `Info-goto-node` | Help/Info buffer |
| `i` | `Info-index` | Help/Info buffer |
| `s` | `Info-search` | Help/Info buffer |
| `T` | `Info-toc` | Help/Info buffer |
| `<` | `Info-top-node` | Help/Info buffer |
| `>` | `Info-final-node` | Help/Info buffer |
| `[` | `Info-backward-node` | Help/Info buffer |
| `]` | `Info-forward-node` | Help/Info buffer |
| `q` | `quit-window` | Current buffer |

## Comint (shells, REPL, agent-shell)

| Keys | Command | Really opens |
| --- | --- | --- |
| `RET` | `comint-send-input` | Comint buffer |
| `C-c C-c` | `comint-interrupt-subjob` | Comint buffer |
| `C-c C-z` | `comint-stop-subjob` | Comint buffer |
| <code>C-c C-\</code> | `comint-quit-subjob` | Comint buffer |
| `C-c C-d` | `comint-send-eof` | Comint buffer |
| `C-c C-u` | `comint-kill-input` | Comint buffer |
| `C-c C-r` | `comint-show-output` | Comint buffer |
| `C-c C-e` | `comint-show-maximum-output` | Comint buffer |
| `C-c C-o` | `comint-delete-output` | Comint buffer |
| `C-c C-p` | `comint-previous-prompt` | Comint buffer |
| `C-c C-n` | `comint-next-prompt` | Comint buffer |
| `M-p` | `comint-previous-input` | Comint buffer |
| `M-n` | `comint-next-input` | Comint buffer |
| `C-c .` | `comint-insert-previous-argument` | Comint buffer |
| `C-c C-l` | `comint-dynamic-list-input-ring` | Comint buffer |

## Regenerate

```bash
emacsclient --eval "(load \"$PWD/scripts/dump-keymap-data.el\")"
python3 scripts/gen-keymap.py
```

`KEYMAP_DUMPDIR` (default `/tmp/keymap-dumps`) holds the raw dumps.
The curated key lists live in `scripts/gen-keymap.py`.
