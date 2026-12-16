# Emacs keys field guide

Small htmx + Tailwind book. Chapters are plain Markdown in `chapters/`.

Run from the repo root:

```bash
python3 -m http.server -d docs 8000
```

Open http://localhost:8000

## Files

| File | Role |
| --- | --- |
| `index.html` | Shell, sidebar, reading pane |
| `app.js` | htmx fetch, marked render, nav, filter, shortcuts |
| `chapters/*.md` | Chapters |
| `chapters.js` | Chapter list |
| `quizzes.js` | Per-chapter check questions |
| `games.js` | Per-chapter key-run targets |
| `styles.css` | Keycaps, tables, mobile polish |
| `vendor/` | htmx, marked, Tailwind pinned locally |

## Keys

`←` `→` change chapters. `/` filters chapters.

All keybindings are shown as Meow sequences in the reference tables and quizzes, with mnemonic phrases and the original Emacs chord for reference.

Each chapter ends with a check quiz and a jump-and-run Key Run game. Clear both to unlock the next chapter. Progress is saved in `localStorage`.
