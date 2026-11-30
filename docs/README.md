# docs

The project website, served by **GitHub Pages** from this folder
(Settings → Pages → Deploy from branch → `main` / `/docs`).

These files are **hand-written source**, not generated output. Edit them directly
(see [`../decisions.md`](../decisions.md)).

- `index.html` — the single page: overview, install steps, Issues link, Buy Me a Coffee.
- `style.css` — styles (light and dark mode).
- `.nojekyll` — tells GitHub Pages to serve files as-is.
- `images/` — site images:
  - `app-icon.png` — app icon (exported from `packaging/AppIcon.icns`; also the favicon).
  - `icon-headphones.png`, `icon-speaker.png` — the two menu bar icons (Apple SF Symbols, rendered black; inverted by CSS in dark mode).
  - `right-click-menu.png` — screenshot of the right-click menu.

Rules: plain HTML/CSS only, no build step, no JavaScript frameworks. Keep install
instructions in sync with [`../README.md`](../README.md).
