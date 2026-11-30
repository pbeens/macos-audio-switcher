---
version: alpha
name: Peter Beens Website Standard
description: A warm, restrained, accessible design system for Peter Beens content, curriculum, software, and utility websites.
colors:
  primary: "#202124"
  accent: "#a65335"
  accent-strong: "#7d3825"
  accent-soft: "#f3dfd5"
  on-accent: "#fffaf7"
  light:
    background: "#fbfaf7"
    surface: "#ffffff"
    surface-soft: "#f1ede7"
    text: "#202124"
    muted: "#5f6368"
    line: "#e4dfd7"
  dark:
    background: "#202124"
    surface: "#2a2c2f"
    surface-soft: "#35383c"
    text: "#f5f5f2"
    muted: "#c0c2c5"
    line: "#46494d"
    accent: "#e3a080"
    accent-strong: "#f0b99e"
    accent-soft: "#4a2c22"
    on-accent: "#2a1710"
typography:
  body:
    fontFamily: "Space Grotesk, ui-sans-serif, system-ui, sans-serif"
    fontSize: "16px"
    lineHeight: 1.6
  heading:
    fontFamily: "Space Grotesk, ui-sans-serif, system-ui, sans-serif"
    fontWeight: 750
  editorial-heading:
    fontFamily: "Georgia, Times New Roman, serif"
    fontWeight: 500
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "40px"
  section: "76px"
rounded:
  control: "8px"
  card: "8px"
  tag: "6px"
motion:
  standard:
    duration: "180ms"
    timingFunction: "ease-out"
---

## Overview

Peter Beens websites should feel clear, practical, calm, and authored by a real person. They should be easy to read, easy to navigate, and visually related without being identical.

The standard is designed for research archives, curriculum sites, documentation, software pages, and focused utilities. Games and highly visual experiments may use their own expressive visual language while retaining accessibility, responsive behaviour, and a recognizable connection to the Peter Beens ecosystem.

The primary reference site is `https://peter.beens.ca/`. The overall identity is:

> Explore. Build. Share.

Use warm paper, charcoal ink, restrained clay accents, clear hierarchy, and deliberate whitespace. Avoid generic SaaS decoration, excessive gradients, ornamental glass effects, and visual decisions that make the site feel machine-generated.

## Design goals

- Make the site purpose obvious within a few seconds.
- Prioritize readable content over decorative presentation.
- Keep navigation predictable across related sites.
- Support light and dark modes on standard sites.
- Make the same design language work in standalone HTML and Quarto.
- Preserve room for site-specific identity where the audience or interaction model requires it.
- Prefer durable, simple CSS over framework-specific styling when practical.

## Colors

The YAML tokens above are normative. Use semantic roles rather than scattering raw colour values through markup or stylesheets.

- Warm paper is the default light-mode page background.
- Charcoal is the default text colour and the preferred primary-action colour.
- Clay is the signal colour for eyebrows, links, progress, selected states, focus rings, and occasional highlights.
- Clay should not fill every button, card, or section.
- Use `on-accent` whenever text is placed on an accent-coloured surface. Never assume white text is accessible on a light accent.
- Do not introduce a second signal colour without documenting the reason in `DESIGN.local.md` or the project decision log.
- Error, warning, and success colours may be added when the product needs them, but they must meet WCAG AA contrast requirements and remain secondary to the brand palette.

## Typography

- Use Space Grotesk when available, with the system fallback stack defined in the tokens.
- Keep body text at least 16px.
- Use a readable line length of approximately 60–80 characters for long-form content.
- Use the editorial serif only for research/archive titles or other places where it improves reading character.
- Avoid oversized display text. Landing-page headings should generally remain below 4.5rem unless the content and viewport justify it.
- Do not use uppercase text as the primary information hierarchy. Small uppercase eyebrows are acceptable for labels and categories.
- Use `rem` or responsive units for scalable type and spacing.

## Layout and spacing

- Use a centred content container with a comfortable maximum width, usually between 1080px and 1200px.
- Preserve generous but purposeful whitespace.
- Use the spacing tokens for gaps, padding, and section separation.
- Use a simple 1px line or a quiet surface change to separate sections before reaching for shadows.
- Cards should use modest 8px corners. Avoid a page made entirely from floating cards.
- Use shadows sparingly and softly. Borders and contrast should do most of the structural work.
- Keep layouts responsive from the beginning. Test at a narrow mobile width, a tablet width, and a desktop width.

## Header and navigation

- Keep the header simple and stable.
- Do not use a frosted or blurred header by default.
- The header may contain the site name, primary navigation, a compact theme control, and an optional Buy Me a Coffee link.
- Keep the theme control visually secondary to the site’s primary action.
- Use clear text labels or accessible icon labels; do not rely on an icon alone.
- On small screens, collapse or hide secondary navigation rather than allowing the header to overflow.

## Theme switching

Standard sites should support both light and dark mode unless the site is an intentional game or highly visual exception.

Implementation requirements:

1. Define semantic CSS variables for both modes.
2. Respect `prefers-color-scheme` on first load when there is no saved user preference.
3. Provide a visible, keyboard-accessible toggle.
4. Store the user’s choice locally when practical.
5. Update the toggle’s accessible name and `aria-pressed` state when the mode changes.
6. Check text, links, buttons, borders, code blocks, tables, images, and focus indicators in both modes.
7. Never use a light accent with white text unless contrast has been verified.

Recommended structure:

```css
:root {
  --color-background: #fbfaf7;
  --color-surface: #ffffff;
  --color-text: #202124;
  --color-muted: #5f6368;
  --color-accent: #a65335;
  --color-on-accent: #fffaf7;
}

[data-theme="dark"] {
  --color-background: #202124;
  --color-surface: #2a2c2f;
  --color-text: #f5f5f2;
  --color-muted: #c0c2c5;
  --color-accent: #e3a080;
  --color-on-accent: #2a1710;
}
```

## Buy Me a Coffee

When a site is a public resource, open-source utility, software project, or other work that visitors may want to support, place a compact support link in the top-right portion of the header.

Use:

```text
Label: Buy Me a Coffee
URL: https://buymeacoffee.com/pbeens
```

The link should include a small coffee graphic or icon plus text. It should remain readable in both themes, be keyboard accessible, and not compete with the primary site action. It may be omitted from games or sites where it would interrupt the experience.

## Components

### Primary action

- Prefer a charcoal fill with the current background colour as the label.
- Use the clay accent for secondary emphasis, selected states, or progress.
- Use an 8px radius rather than a capsule shape.
- Make the clickable area comfortable on touch devices.

### Secondary links

- Use clay or charcoal text with a clear hover and focus state.
- Do not add arrows to every link or button.
- Make external links distinguishable when context requires it.

### Tags and metadata

- Use small, rectangular labels with a 6px radius.
- Keep metadata visually subordinate to titles and actions.
- Do not use tags as decoration when they do not help navigation or understanding.

### Cards and panels

- Use cards for meaningful grouping, not for every paragraph.
- Prefer a border or surface change before a large shadow.
- Keep card padding consistent with the spacing scale.

### Search and filtering

- Search fields should have an explicit accessible label or placeholder.
- Filtering controls should communicate the active state.
- Empty results should explain what happened and how to recover.

### Code, tables, and long-form content

- Preserve readable line length and horizontal scrolling for long code lines.
- Tables must remain usable on mobile, either through responsive layout or controlled horizontal scrolling.
- Do not rely on colour alone to communicate status or category.

## Site-family guidance

### Research and reference

Use the editorial serif selectively, prioritise search and browsing, and keep the page calm. Make source links, dates, metadata, and update status clear.

### Curriculum and learning

Make the learning path obvious. Use progress, unit structure, expectations, and resource links consistently. Keep visual emphasis on clarity rather than gamification unless the lesson explicitly requires it.

### Software and product

Show the product purpose and primary action quickly. Include platform information, screenshots or a useful interface preview, download/repository links, version information when relevant, and support options.

### Utilities

Prioritise the task. The utility may use an app-like layout, but should still provide a clear title, help or instructions, theme support where practical, accessible controls, and a route back to the broader ecosystem.

### Games and playful experiences

Games may use a distinct palette, typography, and composition. They should still meet accessibility and responsive requirements, provide clear controls and instructions, support theme switching when practical, and avoid forcing a content-site layout onto the game screen.

## Implementation contract

An agent applying this standard should inspect the repository first and preserve its working build system. Do not introduce a framework merely to apply the design standard.

### Standalone HTML

If the repository is a standalone HTML site and does not already have an equivalent structure, create:

```text
assets/
  css/
    site.css
  js/
    theme.js
```

`site.css` must contain the semantic tokens, base typography, layout primitives, theme rules, and shared component rules. `theme.js` must implement preference detection, the theme toggle, local preference persistence, and the toggle’s accessible state.

If the site is a single-file experiment, keep the implementation inline only when creating separate files would make the project harder to maintain. In that case, preserve the same semantic variable names and theme behaviour.

### Quarto

For a Quarto site, use the site’s existing structure when present. Otherwise create or update:

```text
_quarto.yml
styles.css
assets/
  js/
    theme.js
```

The Quarto configuration must include the shared stylesheet. Use `styles.css` for the standard tokens and components, and `theme.js` for the theme toggle when Quarto’s built-in theme controls do not provide the required behaviour. Do not edit generated `docs/` output by hand.

### Existing CSS or framework

If the repository already uses a stylesheet, Bootstrap, Tailwind, or another framework:

- preserve the existing build and deployment workflow
- map the standard tokens into the existing system where practical
- remove conflicting defaults only when they directly prevent the standard from being applied
- avoid introducing duplicate button, card, or theme systems
- document unavoidable deviations in `DESIGN.local.md`

## Agent workflow

Before changing a site’s interface:

1. Read this `DESIGN.md`.
2. Read `DESIGN.local.md` if it exists.
3. Read the repository’s `AGENTS.md`, `README.md`, and active task file.
4. Identify the site family and implementation type.
5. Inspect the existing CSS, layout, theme logic, and build commands.
6. Write a concise implementation plan before a non-trivial redesign.
7. Preserve content and behaviour unless the user requests changes.
8. Implement the smallest coherent change that brings the site toward this standard.
9. Verify light mode, dark mode, mobile layout, keyboard navigation, focus states, and the site’s primary workflow.
10. Update the repository documentation and task notes when structure or workflow changes.

Do not make a site look generic merely to satisfy the standard. The standard defines roles and constraints; it does not erase the site’s purpose.

## Local exceptions

Use `DESIGN.local.md` for intentional site-specific differences. Keep exceptions short and explain:

- what differs
- why the site needs the difference
- which standard rules remain unchanged
- when the exception should be reconsidered

Games, branded partner sites, and highly interactive tools are the most likely exceptions.

## Maintaining this file

`DESIGN.md` is a versioned source of truth, not a session log. Agents may update it only when the user approves a durable change to the shared design standard.

When updating the standard:

1. Change the canonical file first.
2. Update the tokens and prose together.
3. Update the prototype or reference implementation.
4. Verify light and dark contrast.
5. Record the decision in `decisions.md` when the change is consequential.
6. Propagate the approved file to relevant repositories.
7. Record the standard revision or date in each repository’s task notes.

If a copied `DESIGN.md` is missing basic sections, an agent may restore the missing baseline sections from the canonical version. It must not invent new brand tokens or silently overwrite local exceptions. Ask before replacing a materially different local design system.

## Do’s and don’ts

Do:

- use warm paper and charcoal as the foundation
- use clay as a restrained signal
- keep primary actions obvious
- support light and dark themes
- include Buy Me a Coffee where it suits the site
- test mobile, keyboard, and contrast behaviour
- preserve purposeful site-family differences

Don’t:

- use green, blue, or another second brand accent without documenting it
- use gradients, glass effects, or oversized shadows as default decoration
- make every element a pill or floating card
- use colour alone to communicate meaning
- put white text on a light accent without checking contrast
- replace a working project structure with a new framework just to apply the standard
- treat this file as a changelog or task list

## References

- Primary ecosystem site: `https://peter.beens.ca/`
- Buy Me a Coffee: `https://buymeacoffee.com/pbeens`
- Design standard project: `https://github.com/pbeens/create-website-design-standard`
