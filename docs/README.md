# docs

The project website, served by **GitHub Pages** from this folder
(Settings → Pages → Deploy from branch → `main` / `/docs`).

These files are **hand-written source**, not generated output. Edit them directly
(see [`../decisions.md`](../decisions.md)).

- `index.html` — the single page: overview, install steps, Issues link, Buy Me a Coffee.
- `assets/css/site.css` — design tokens, layout, components, light and dark themes.
- `assets/js/theme.js` — theme toggle (follows the OS on first visit, remembers the visitor's choice).
- `.nojekyll` — tells GitHub Pages to serve files as-is.
- `images/` — site images:
  - `app-icon.png` — app icon (exported from `packaging/AppIcon.icns`; also the favicon).
  - `icon-headphones.png`, `icon-speaker.png` — the two menu bar icons (Apple SF Symbols, rendered black; inverted by CSS in the dark theme).
  - `right-click-menu.png` — screenshot of the right-click menu.

Design: follows the Peter Beens Website Standard in [`../DESIGN.md`](../DESIGN.md), with exceptions in
[`../DESIGN.local.md`](../DESIGN.local.md).

Rules: plain HTML/CSS and small vanilla JS only, no build step, no frameworks. Keep install
instructions in sync with [`../README.md`](../README.md).
