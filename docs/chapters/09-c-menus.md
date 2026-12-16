# Config menus (C-c)

Your `C-c` menu. Global keys added by this config.

| Want | Use |
| --- | --- |
| Search keys here | `C-c K` |
| Reload config | `C-c C-l` |
| Diagnostics | `C-c f` |
| Ripgrep menu | `C-c s` |
| Translate | `C-c g` |
| AI menu | `C-c A` |
| Text variants / rotate | `C-c v` |
| Org / Org-roam | `C-c o` / `C-c n` |
| Multiple cursors | `C-c m` |
| Window hydra | `C-c w` |

## Keys

| Keys | Command | Opens |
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
