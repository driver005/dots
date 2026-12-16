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
| `styles.css` | Keycaps, tables, mobile polish |
| `vendor/` | htmx, marked, Tailwind pinned locally |

## Keys

`←` `→` change chapters. `/` filters chapters.
