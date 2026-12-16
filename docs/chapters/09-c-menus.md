# Config menus (C-c)

`C-c` is the user key space. This config groups it by task: AI, text, Org, roam, keys, reload. Every subkey is global.

<div class="diagram"><p class="diagram-title">C-c groups</p><div class="branches"><div class="branch"><p class="branch-label">AI</p><div class="node"><code>C-c A</code><small>chat, agent, commit, model, lookup</small></div></div><div class="branch"><p class="branch-label">text</p><div class="node"><code>C-c v</code><small>rotate, string styles</small></div></div><div class="branch"><p class="branch-label">Org</p><div class="node"><code>C-c o</code><small>agenda, capture, switch</small></div><div class="node"><code>C-c n</code><small>roam</small></div></div><div class="branch"><p class="branch-label">tools</p><div class="node"><code>C-c K</code><small>key search</small></div><div class="node"><code>C-c C-l</code><small>reload</small></div><div class="node"><code>C-c f</code><small>diagnostics</small></div></div><div class="branch"><p class="branch-label">search and edit</p><div class="node"><code>C-c r</code><small>ripgrep</small></div><div class="node"><code>C-c q</code><small>visual replace</small></div><div class="node"><code>C-c m</code><small>cursors</small></div><div class="node"><code>C-c w</code><small>windows</small></div></div></div><p class="flow-caption">C-c A o looks up the symbol online. C-c A O chooses the lookup provider. C-c A g writes a commit message.</p></div>

## Pick between

| Need | Use | Why |
| --- | --- | --- |
| Find a key in this buffer | `C-c K` | Searchable binding list |
| Reload config | `C-c C-l` | After editing dotfiles |
| Diagnostics | `C-c f` | Flymake list |
| Ripgrep menu | `C-c s` | Extra ripgrep actions |
| Visual replace | `C-c q` | vr/query-replace |
| Translate | `C-c g` | gt |
| AI commands | `C-c A` | Prefix menu |
| Text variants | `C-c v` | rotate and inflect |
| Org / roam | `C-c o` / `C-c n` | Prefix menus |
| Multiple cursors | `C-c m` | Hydra |
| Window hydra | `C-c w` | ace-window hydra |
| Themes | `C-c T` | consult-theme |

## How to

1. Start a chat: `C-c A e`.
2. Look up a symbol online: `C-c A o`.
3. Change identifier style: `C-c v i s` (snake).
4. Find which key does something: `C-c K`.

## Reference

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
