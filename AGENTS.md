# AGENTS.md

## Purpose
A free, open-source macOS menu bar app that switches between two chosen audio
output devices with one click. Left-click toggles; right-click opens a popup to
pick the two devices. Distributed as donationware (Buy Me a Coffee: `pbeens`).

## Scope
- The app (Swift, AppKit `NSStatusItem`, CoreAudio).
- Build and packaging into an unsigned `.dmg` for GitHub Releases.
- A plain HTML/CSS GitHub Pages site in `docs/`.

## Platform Constraints
- Apple Silicon (arm64), minimum macOS 11 Big Sur.
- No Apple Developer account: ad-hoc signing only, no notarization.
  User-facing install docs must explain the Gatekeeper "Open Anyway" step.
- Do not use APIs newer than macOS 11 without an `@available` fallback.

## Folder Map
| Path | Contents |
|---|---|
| `Package.swift`, `Sources/AudioSwitcher/` | App source |
| `packaging/` | `Info.plist` and other bundle resources |
| `scripts/` | Build and packaging utilities (`build-app.sh`) |
| `exports/` | Built `.app`/`.dmg` (git-ignored, disposable) |
| `docs/` | Hand-written GitHub Pages site (source, not generated) |
| `DESIGN.md` | Shared Peter Beens Website Standard (canonical; do not edit without approval) |
| `DESIGN.local.md` | Site-specific exceptions to `DESIGN.md` |
| `CHANGELOG.md` | User-facing release notes (Keep a Changelog format) |
| `tasks.md` | Active plan and next steps |
| `decisions.md` | Dated record of consequential decisions |
| `prompts.md` | Log of program-related user prompts |

## Rules for Agents
- Read this file first, then `tasks.md` when work is active.
- Keep this file concise and durable; do not turn it into a session log or changelog.
- Store active plans and changing tasks in `tasks.md`.
- Before non-trivial work, write a short plan in `tasks.md` (goal, steps,
  assumptions, risks, success criteria). Get user approval before substantial,
  risky, or structural changes. Update `tasks.md` after implementation and verification.
- Consult `decisions.md` before consequential changes; add a dated entry when a
  durable decision is made or changed.
- Record each program-related user prompt at the top of `prompts.md`
  (timestamp, goal, paraphrased summary, hostname, agent name, optional technical
  context). Paraphrase; do not transcribe. Skip admin/meta prompts.
- Ask before major structural changes (new top-level folders, toolchain changes).
- Do not commit, push, tag, or publish releases without explicit user approval.

## Conventions
- Swift: standard Swift API naming; keep CoreAudio code isolated from UI code.
- Build: `scripts/build-app.sh` is the single entry point; verify with a clean
  build before declaring work done.
- Version numbers live in `packaging/Info.plist`. On each release, add a
  dated entry for the new version at the top of `CHANGELOG.md` and update the
  version tag in `docs/index.html`.
- Folder and file names: lowercase kebab-case, except where Swift/SwiftPM
  conventions require otherwise (`Sources/`, `Package.swift`, type names).
- Website: follows `DESIGN.md` (software/product site, standalone HTML). Before any
  site UI change, read `DESIGN.md`, then `DESIGN.local.md`, and follow its agent workflow
  (verify light/dark, mobile, keyboard, focus). Styles live in `docs/assets/css/site.css`,
  theme toggle in `docs/assets/js/theme.js`; plain HTML/CSS/vanilla JS, no build step,
  no frameworks. Screenshots go in `docs/images/`. Edit `docs/` directly (see `decisions.md`).
- Do not edit `DESIGN.md` unless the user approves a change to the shared standard;
  record site-specific deviations in `DESIGN.local.md` instead.
- Every organizational folder has a `README.md`; update it when its role changes.
- When adding or changing a document, update the nearest README/index link in the
  same change. Use relative links; no orphan documents.

## Outputs
- Build artifacts go to `exports/` only; never commit them.
- Releases are uploaded manually to GitHub Releases.

## Skill Opportunities
When a multi-step workflow repeats (for example, cutting a release or refreshing
screenshots), propose a project skill in `skills/<name>/SKILL.md` with purpose,
triggers, inputs/outputs, steps, safety checks, and verification criteria.

## Documentation Updates
When structure, build steps, or install steps change, update `README.md`,
the affected folder READMEs, the site in `docs/`, and this file if needed.

> [!NOTE]
> This project was initialized using the agentic master prompt provided by [AgenticProjectInitializer](https://github.com/pbeens/AgenticProjectInitializer/blob/main/master-prompt.md).
