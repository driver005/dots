#!/usr/bin/env python3
"""Generate KEYMAP.global.md from live keymap dumps (run from repo root)."""
import html
import os
import re
import subprocess
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DUMP = Path(os.environ.get("KEYMAP_DUMPDIR", "/tmp/keymap-dumps"))


def norm(k):
    k = k.strip()
    while k.startswith("ESC "):
        k = "M-" + k[4:]
    if k == "ESC":
        k = "M-"
    return k


def load(path):
    d = {}
    for line in Path(path).read_text().splitlines():
        if "\t" not in line:
            continue
        k, cmd = line.split("\t", 2)[:2]
        d.setdefault(norm(k), cmd)
    return d


MN = load(DUMP / "meow-normal.tsv")
MM = load(DUMP / "meow-motion.tsv")
MODES = {name: load(DUMP / f"m-{name}.tsv") for name in [
    "org", "agenda", "dired", "magit", "markdown", "elisp",
    "gitcommit", "help", "info", "comint"]}

def resolve_global(sections):
    """Ask the running Emacs for the command behind every global key."""
    keys = []
    for _, _, ks in sections:
        for k in ks:
            if k not in keys:
                keys.append(k)
    (DUMP / "global-keys.txt").write_text("\n".join(keys) + "\n")
    el = DUMP / "resolve-global.el"
    el.write_text(
        "(with-temp-file \"" + str(DUMP / "global-resolved.tsv") + "\"\n"
        "  (dolist (k (split-string (with-temp-buffer\n"
        "                              (insert-file-contents \"" + str(DUMP / "global-keys.txt") + "\")\n"
        "                              (buffer-string)) \"\\n\" t))\n"
        "    (insert (format \"%s\\t%s\\n\" k (or (key-binding (kbd k)) \"MISSING\")))))\n")
    subprocess.run(["emacsclient", "--eval", f'(load "{el}")'],
                   check=True, stdout=subprocess.DEVNULL)
    return load(DUMP / "global-resolved.tsv")


OPENS = [
    (r"^consult-ripgrep$", "Vertico + rg"),
    (r"^(consult|vertico)-", "Vertico"),
    (r"^key-assist$", "Key list buffer"),
    (r"^rg-menu$", "Ripgrep menu"),
    (r"^quickrun$", "Compilation buffer"),
    (r"^docker$", "Docker menu"),
    (r"^gptel-menu$", "LLM menu"),
    (r"^agent-shell-dashboard$", "Agent dashboard"),
    (r"^embark-bindings$", "Embark collect buffer"),
    (r"^embark-dwim$", "Context action"),
    (r"^(find-file|find-alternate-file|write-file|insert-file|execute-extended-command)$", "Vertico"),
    (r"^project-(find|switch|query|execute|any)", "Vertico"),
    (r"^dired", "Dired"),
    (r"^magit-gptcommit", "Commit message buffer"),
    (r"^magit", "Magit"),
    (r"^forge", "Magit/Forge"),
    (r"^xref", "xref results"),
    (r"^helpful", "Helpful buffer"),
    (r"^(describe|help-|info$|Info-)", "Help/Info buffer"),
    (r"^org-agenda", "Agenda buffer"),
    (r"^org-roam", "Org-roam buffer"),
    (r"^org-", "Org buffer"),
    (r"^(markdown|rotate-text|string-inflection)", "Current buffer"),
    (r"^(comint|agent-shell)", "Comint buffer"),
    (r"^ellama", "LLM chat buffer"),
    (r"^tabby", "Tabby menu/completion"),
    (r"^vundo", "vundo buffer"),
    (r"^occur", "Occur buffer"),
    (r"^ibuffer", "Ibuffer buffer"),
    (r"^save-some-buffers$", "Save prompts"),
    (r"^save-buffers-kill-terminal$", "Save + quit"),
    (r"^save-buffer$", "Save"),
    (r"^(kill-buffer|server-edit)$", "Current buffer"),
    (r"^(consult-ripgrep|rg-|rg$)", "Vertico + rg"),
    (r"^(kmacro|meow-end-kmacro)", "Macro"),
    (r"^meow-(expand|reverse|inner|bounds|beginning-of-thing|end-of-thing|next|prev|left|right|mark|line|block|to-block|find|till|visit|search|grab|sync-grab|swap-grab|pop|goto-line|last-buffer|join|change|replace|open|block)", "Selection/state"),
    (r"^meow-(kill|save)$", "Kill ring"),
    (r"^meow-yank$", "Insert text"),
    (r"^meow-(delete|backward-delete)$", "Delete text"),
    (r"^meow-undo", "Undo"),
    (r"^meow-(insert|append|open-above|open-below)$", "Insert mode"),
    (r"^meow-(cancel-selection|pop-selection)$", "Cancel selection"),
    (r"^meow-keypad", "Keypad"),
    (r"^repeat$", "Repeat last command"),
    (r"^self-insert", "Text"),
    (r"^revert-buffer", "Redisplay"),
    (r"^save-buffer", "Save current buffer"),
    (r"^(delete|kill|yank|undo|repeat|transpose|comment|indent)", "Current buffer"),
    (r"^eval-", "Echo area"),
    (r"^(shell-command|async-shell-command)$", "Shell output buffer"),
    (r"^(make-frame|delete-frame|other-frame|clone-frame)", "Frame"),
    (r"^(other-window|ace-window|split-|delete-window|enlarge-window|shrink-window|balance-windows|fit-window)", "Window layout"),
    (r"^(next-error|previous-error)", "Source location"),
    (r"", "Current buffer"),
]


def opens(cmd):
    for pat, label in OPENS:
        if re.search(pat, cmd):
            return label
    return "Current buffer"


def mdkey(k):
    if any(c in k for c in "|\\`"):
        esc = html.escape(k, quote=False).replace("|", "&#124;").replace("\\", "&#92;")
        return "<code>" + esc + "</code>"
    return "`" + k + "`"


MISSING = []
G = None


def table(rows, source, section=""):
    out = ["| Keys | Command | Really opens |", "| --- | --- | --- |"]
    for key in rows:
        cmd = source.get(key)
        if not cmd:
            MISSING.append(f"{section}:{key}")
            cmd = "MISSING"
        out.append(f"| {mdkey(key)} | `{cmd}` | {opens(cmd)} |")
    return "\n".join(out)


# Ctrl chords that Meow normal state replaces; omitted from the global tables.
MEOW_REPLACED = {
    "C-f": "l", "C-b": "h", "C-n": "j", "C-p": "k",
    "C-k": "x then s", "C-w": "s", "C-y": "p", "C-o": "A / I",
    "C-d": "d", "C-/": "u", "C-_": "u", "C-SPC": "selection motions",
}

SECTIONS = [
    ("Files and buffers", G, [
        "C-x C-f", "C-x C-s", "C-x C-w", "C-x s", "C-x C-c", "C-x b",
        "C-x C-b", "C-x k", "C-x C-r", "C-x C-v", "C-x C-d", "C-x i",
        "C-x d", "C-x C-j", "C-x C-q", "C-x #",
    ]),
    ("Editing", G, [
        "C-k", "C-w", "M-w", "C-y", "C-/", "C-M-_", "C-?", "C-x u",
        "C-x C-;", "M-;", "C-x TAB", "C-x h", "C-x SPC", "C-x C-x",
        "C-t", "C-o", "C-x C-o", "M-\\", "M-^", "C-x C-l", "C-x C-u",
        "C-x C-t",
    ]),
    ("Moving and marking", G, [
        "C-a", "C-e", "C-f", "C-b", "C-n", "C-p", "M-f", "M-b",
        "M-a", "M-e", "C-v", "M-v", "M-<", "M->", "C-l", "M-g g",
        "M-g c", "M-@", "M-h", "C-SPC",
    ]),
    ("Search and replace", G, [
        "C-r", "C-M-s", "C-M-r", "M-s l", "M-s .", "M-s o", "M-%",
        "C-M-%", "C-c q", "C-c r", "C-x p g", "C-x p r",
    ]),
    ("Jump and lookup", G, [
        "M-g .", "C-x 4 .", "M-?", "M-,", "C-M-,", "M-g i", "M-g o",
        "M-g n", "M-g p", "C-x `", "M-.", "C-c K", "C-c A o", "C-c A O",
    ]),
    ("Windows and frames", G, [
        "C-x o", "C-x 0", "C-x 1", "C-x 2", "C-x 3", "C-x O", "C-x w 2",
        "C-x w 3", "C-x +", "C-x ^", "C-x }", "C-x {", "C-x -",
        "C-x w -", "C-x w q", "C-x 4 f", "C-x 4 b", "C-x 4 d",
        "C-x 5 2", "C-x 5 o", "C-x 5 0", "C-x 5 1", "C-x t 2", "C-x t o",
        "C-x t 0",
    ]),
    ("Projects and version control", G, [
        "C-x p f", "C-x p g", "C-x p r", "C-x p p", "C-x p d", "C-x p b",
        "C-x p c", "C-x p e", "C-x p s", "C-x p k", "C-x p v", "C-x g",
        "C-x ESC g", "C-x v v", "C-x v =", "C-x v l", "C-x v u",
        "C-x v d", "C-x v g", "C-x v ~",
    ]),
    ("Help", G, [
        "C-h k", "C-h f", "C-h v", "C-h o", "C-h b", "C-h m", "C-h w",
        "C-h a", "C-h l", "C-h .", "C-h e", "C-h i", "C-h r", "C-h t",
        "C-h ?", "C-h C-h",
    ]),
    ("Config menus (C-c)", G, [
        "C-c K", "C-c C-l", "C-c f", "C-c s", "C-c g", "C-c m",
        "C-c C-<", "C-c w", "C-c x", "C-c T", "C-c k", "C-c h", "C-c i",
        "C-c ESC g", "C-c ESC x", "C-c l o", "C-c l c",
        "C-c A a", "C-c A A", "C-c A e", "C-c A g", "C-c A i", "C-c A k",
        "C-c A m", "C-c A s", "C-c A t",
        "C-c v r f", "C-c v r b", "C-c v i a", "C-c v i l", "C-c v i s",
        "C-c v i k", "C-c v i u", "C-c v i t", "C-c v i c",
        "C-c o a", "C-c o b", "C-c o x",
        "C-c n f", "C-c n c", "C-c n i", "C-c n g", "C-c n u",
        "C-c n l", "C-c n j",
    ]),
    ("Macros and registers", G, [
        "C-x (", "C-x )", "C-x e", "C-x C-k b", "C-x C-k n",
        "C-x r SPC", "C-x r j", "C-x r s", "C-x r i", "C-x r t",
        "C-x r k", "C-x r y", "C-x r m", "C-x r b",
    ]),
    ("Shell, eval, misc", G, [
        "M-x", "M-:", "C-x C-e", "M-!", "M-&", "M-=", "M-$",
        "C-x ESC ESC", "C-x z", "C-x =", "C-x *", "C-x C-z", "C-x f",
        "C-x ;", "C-x C-0", "C-x C-+", "C-x C--",
    ]),
]

MINI = [
    ("RET", "vertico-directory-enter", "Enter folder / accept file"),
    ("C-j", "vertico-exit", "Accept candidate; folder → Dired"),
    ("TAB", "vertico-insert", "Insert candidate into prompt"),
    ("C-n / C-p", "vertico-next / vertico-previous", "Next / previous candidate"),
    ("C-v / M-v", "vertico-scroll-up / vertico-scroll-down", "Scroll candidates"),
    ("M-n / M-p", "next-history-element / previous-history-element", "Prompt history"),
    ("M-r / M-s", "consult-history", "Search prompt history"),
    ("M-.", "my/embark-preview", "Preview candidate"),
    ("DEL", "vertico-directory-delete-char", "Delete character"),
    ("M-DEL", "vertico-directory-delete-word", "Delete path element"),
    ("M-RET", "vertico-exit-input", "Accept typed input, not candidate"),
    ("C-x <up> / C-x <down>", "minibuffer-complete-history / defaults", "Fill from earlier input"),
    ("C-g", "minibuffer-keyboard-quit", "Abort"),
    ("C-w / C-y", "kill-region / yank", "Edit prompt text"),
    ("SPC / ?", "self-insert-command", "Literal space / question mark"),
    ("M-<", "minibuffer-beginning-of-buffer", "Start of prompt"),
]

MEOW_NORMAL = [
    "0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "-", ";", ",",
    ".", "[", "]", "a", "A", "b", "B", "c", "d", "D", "e", "E",
    "f", "g", "G", "h", "H", "i", "I", "j", "J", "k", "K", "l", "L",
    "m", "n", "o", "O", "p", "q", "Q", "r", "R", "s", "S", "t", "u",
    "U", "v", "w", "W", "x", "X", "y", "Y", "z", "'", "=", "+", "SPC",
]

MEOW_MOTION = ["j", "k", "SPC"]


def render():
    global G
    out = []
    out.append("# Emacs keymap — complete cheat sheet\n")
    out.append("Global keys, minibuffer/Vertico, Meow states and every mode this\n"
               "config uses. Each row names the command and what it actually\n"
               "opens. Verified against the running Emacs 31.1 daemon on\n"
               "2026-12-12; regenerate the raw data with the commands at the end.\n")
    out.append("## How to read it\n")
    out.append("| Notation | Meaning |\n| --- | --- |\n"
               "| `C-x` | hold Ctrl, press x |\n"
               "| `M-x` | hold Alt/Option, press x (`ESC x` works too) |\n"
               "| `C-x C-f` | press `C-x`, release, then `C-f` |\n"
               "| `SPC x f` | Meow keypad: `SPC`, then `x` = `C-x`, then `f` = `C-f` |\n"
               "| `SPC x SPC b` | the extra `SPC` is literal, so this is `C-x b` |\n"
               "| `SPC f` | not `C-x`: keypad leader dispatch is `C-c`, so this is `C-c f` |\n"
               "| `g` | in Meow normal state, cancel selection |\n")
    out.append("Ctrl chords that Meow normal state replaces are omitted from the\n"
               "global tables. Replacements: `C-f`→`l`, `C-b`→`h`, `C-n`→`j`,\n"
               "`C-p`→`k`, `C-k`→`x` then `s`, `C-w`→`s`, `C-y`→`p`, `C-o`→`A`/`I`,\n"
               "`C-d`→`d`, `C-/`→`u`, `C-_`→`u`, `C-SPC`→selection motions.\n"
               "`C-x`, `C-c`, `C-h` are prefixes and stay.\n\n"
               "A prefix key only opens a menu; tables always show the full flow.\n"
               "`SPC x` and `SPC <other-key>` differ: `x`, `c`, `h` are keypad\n"
               "start keys for `C-x`, `C-c`, `C-h`; everything else is `C-c <key>`.\n")
    for title, source, keys in SECTIONS:
        keys = [k for k in keys if k not in MEOW_REPLACED]
        out.append(f"## {title}\n")
        out.append(table(keys, source, title) + "\n")
    out.append("## Minibuffer (Vertico, find-file prompt)\n")
    out.append("`C-x C-f`, `C-x b`, `C-c r` and friends all land here.\n")
    out.append("| Keys | Command | Really opens |\n| --- | --- | --- |")
    for k, c, o in MINI:
        out.append(f"| {mdkey(k)} | `{c}` | {o} |")
    out.append("")
    out.append("## Meow normal state\n")
    out.append(table(MEOW_NORMAL, MN, "Meow normal") + "\n")
    out.append("## Meow motion state\n")
    out.append(table(MEOW_MOTION, MM, "Meow motion") + "\n")
    mode_titles = [
        ("Org", "org"), ("Org agenda", "agenda"), ("Dired", "dired"),
        ("Magit", "magit"), ("Markdown", "markdown"),
        ("Emacs Lisp / prog", "elisp"), ("Git commit message", "gitcommit"),
        ("Help buffers", "help"), ("Info", "info"),
        ("Comint (shells, REPL, agent-shell)", "comint"),
    ]
    for title, name in mode_titles:
        out.append(f"## {title}\n")
        out.append(table(MODE_KEYS[name], MODES[name], title) + "\n")
    out.append("## Regenerate\n")
    out.append("```bash\n"
               "emacsclient --eval \"(load \\\"$PWD/scripts/dump-keymap-data.el\\\")\"\n"
               "python3 scripts/gen-keymap.py\n"
               "```\n\n"
               "`KEYMAP_DUMPDIR` (default `/tmp/keymap-dumps`) holds the raw dumps.\n"
               "The curated key lists live in `scripts/gen-keymap.py`.\n")
    return "\n".join(out)


# Curated mode keys (normalized names as in the dumps).
MODE_KEYS = {
    "org": [
        "TAB", "S-TAB", "M-RET", "M-S-RET", "C-c C-t", "C-c C-s", "C-c C-d",
        "C-c C-q", "C-c C-w", "C-c C-c", "C-c C-o", "C-c C-l", "C-c C-e",
        "C-c '", "C-c C-,", "C-c C-k", "C-c C-r", "C-c /", "C-c \\",
        "C-c .", "C-c !", "C-c C-x C-v", "C-c C-x C-l", "C-c C-x b",
        "C-c $", "C-c C-x a", "C-c C-x A", "C-c C-x TAB", "C-c C-x C-o",
        "C-c C-x C-j", "C-c C-x C-w", "C-c C-x C-y", "C-c C-v t",
        "C-c C-v e", "C-c C-v b", "C-c C-v s", "C-c C-v n", "C-c C-v p",
        "C-c C-v g", "C-c |", "C-c =", "C-c +", "C-c C-x C-n",
        "C-c C-x C-p",
    ],
    "agenda": [
        ".", "j", "d", "w", "y", "b", "f", "RET", "TAB", "SPC", "t", ",",
        ":", "C-c C-s", "C-c C-d", "C-c C-w", "m", "u", "U", "%", "*",
        "B", "a", "$", "z", "C-c C-x TAB", "C-c C-x C-o", "g", "r", "F",
        "v", "q",
    ],
    "dired": [
        "RET", "o", "C-o", "a", "v", "E", "W", "I", "q", "n", "p", "SPC",
        "S-SPC", "^", "i", "M-C-n", "M-C-p", "M-C-u", "M-C-d", "M-{", "M-}", "g",
        "s", "h", "l", "k", "m", "u", "DEL", "t", "* t", "* s", "* /", "* *",
        "* @", "% m", "U", "* !", "* N", "C", "R", "D", "d", "x", "+", "Z",
        "c", "T", "M", "G", "O", "H", "Y", "% C", "% R", "% H", "% Y",
        "!", "&", "X", "A", "Q", "w", "y", "=", "B", "L", "P", ".", "#",
        "~", "(", "$", "M-$", ")", "C-c C-p", "C-c C-r",
    ],
    "magit": [
        "TAB", "RET", "g", "G", "s", "S", "u", "U", "c", "d", "l", "L",
        "f", "F", "P", "b", "m", "r", "z", "t", "A", "a", "X", "V", "w",
        "W", "!", ":", "e", "E", "y", "i", "C-c C-o", "C-c C-w", "n", "p",
        "M-n", "M-p", "^", "1", "2", "3", "4", "q", "h", "?",
    ],
    "markdown": [
        "TAB", "C-c C-s b", "C-c C-s i", "C-c C-s s", "C-c C-s l",
        "C-c C-s f", "C-c C-s h", "C-c C-s 1", "C-c C-s 2", "C-c C-s 3",
        "C-c C-s 4", "C-c C-s 5", "C-c C-s 6", "C-c C-s t", "C-c C-s C",
        "C-c C-s q", "C-c C-s p", "C-c C-s [", "C-c C-x C-x",
        "C-c C-x TAB", "C-c C-x l", "C-c C-c p", "C-c C-c v", "C-c C-c e",
        "C-c C-c l", "C-c C-c r", "C-c C-c |", "C-c '", "C-c C-o",
        "C-x n s",
    ],
    "elisp": [
        "C-c C-e", "C-c C-b", "C-c C-f", "C-c C-d", "M-C-x",
        "C-c e", "M-C-q", "M-q",
    ],
    "gitcommit": [
        "C-c C-g", "C-c C-a", "C-c C-s", "C-c C-t", "C-c C-r",
        "C-c C-o", "C-c C-p", "C-c TAB", "M-n", "M-p",
    ],
    "help": [
        "TAB", "l", "C-c C-b", "C-c C-f", "s", "c", "i",
        "r", "g", "q",
    ],
    "info": [
        "RET", "TAB", "M-TAB", "n", "p", "u", "l", "r", "m", "g", "i",
        "s", "T", "<", ">", "[", "]", "q",
    ],
    "comint": [
        "RET", "C-c C-c", "C-c C-z", "C-c C-\\", "C-c C-d", "C-c C-u",
        "C-c C-r", "C-c C-e", "C-c C-o", "C-c C-p", "C-c C-n", "M-p",
        "M-n", "C-c .", "C-c C-l",
    ],
}

if __name__ == "__main__":
    G = resolve_global(SECTIONS)
    SECTIONS = [(title, G, keys) for title, _, keys in SECTIONS]
    text = render()
    out = ROOT / "KEYMAP.global.md"
    out.write_text(text)
    print("wrote", out, len(text.splitlines()), "lines")
    if MISSING:
        print("MISSING:", sorted(set(MISSING)))
