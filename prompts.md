# Prompt Log

Reverse-chronological log of program-related user prompts. Paraphrased, not a transcript.

## 2026-11-30T10:00
- **Goal:** Apply the shared website design standard.
- **Summary:** User added `DESIGN.md`, a personal design standard for making all their sites consistent, and asked to apply it to this project's site and update the agentic files to reference it.
- **Host:** m4-mini
- **Agent:** Claude Code
- **Technical context:** Standalone HTML site; created `docs/assets/css/site.css` and `docs/assets/js/theme.js`, plus `DESIGN.local.md` for the app-icon exception.

## 2026-11-30T09:00
- **Goal:** Soften donation wording and close out v1 tasks.
- **Summary:** User asked to replace the blunt "you can buy me a coffee" wording with "consider buying me a coffee", and confirmed all v1 tasks are done and the app works well, so the task list's current focus should be updated.
- **Host:** m4-mini
- **Agent:** Claude Code

## 2026-11-29T22:35
- **Goal:** Add release notes file.
- **Summary:** User asked for the conventional release-notes file to be included in the project (a changelog).
- **Host:** m4-mini
- **Agent:** Claude Code

## 2026-11-29T22:30
- **Goal:** Add images to the website.
- **Summary:** User added a right-click menu screenshot and asked to include it plus the two menu bar icons on the website, updating the page accordingly.
- **Host:** m4-mini
- **Agent:** Claude Code

## 2026-11-29T19:20
- **Goal:** Implement and finalize version 1.
- **Summary:** User asked to proceed with coding the app and finishing it for a v1 release.
- **Host:** m4-mini
- **Agent:** Claude Code
- **Technical context:** CoreAudio device switching, AppKit status item menus, SMAppService/LaunchAgent login item, generated app icon, 1.0.0 `.dmg`.

## 2026-11-29T19:15
- **Goal:** Resolve open setup questions.
- **Summary:** Confirmed the repo URL and the app name "Audio Switcher", asked to git-ignore the auto-generated VS Code folder, and wants launch at login included in version 1.
- **Host:** m4-mini
- **Agent:** Claude Code

## 2026-11-29T19:06
- **Goal:** Approve the setup plan and generate the project.
- **Summary:** User approved the proposed structure and asked to proceed with creating the files and app scaffold.
- **Host:** m4-mini
- **Agent:** Claude Code

## 2026-11-29T19:03
- **Goal:** Settle distribution, website approach, and macOS support.
- **Summary:** No Apple Developer account; users should download a release and install it themselves, with source available for self-builders. Plain HTML/CSS site served by GitHub Pages from `docs/`. Buy Me a Coffee username is `pbeens`. Support Apple Silicon back to the earliest macOS that runs on it.
- **Host:** m4-mini
- **Agent:** Claude Code
- **Technical context:** Led to macOS 11 target, AppKit `NSStatusItem`, ad-hoc signed `.dmg`.

## 2026-11-29T19:00
- **Goal:** Define the program's purpose.
- **Summary:** Build an open-source macOS menu bar app whose icon toggles between two audio outputs (USB audio and headphones) on left-click, with a right-click popup to choose the two outputs. Host on GitHub with a simple explanatory website (screenshots, link to GitHub Issues) and a Buy Me a Coffee link; the app is free with optional donations.
- **Host:** m4-mini
- **Agent:** Claude Code

## 2026-11-29T18:58
- **Goal:** Initialize an agentic project folder.
- **Summary:** User supplied the AgenticProjectInitializer master prompt to set up a vendor-neutral folder structure with `AGENTS.md`, task tracking, a decision log, and a prompt log.
- **Host:** m4-mini
- **Agent:** Claude Code
