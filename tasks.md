# Tasks

## Current Focus
v1.0.0 is implemented and built; waiting on hands-on testing before the first release.

### Plan (completed 2026-11-29)
- **Goal:** Working menu bar app: left-click toggles between output A and B; right-click menu to pick A/B, launch at login, links, quit.
- **Steps:** `AudioDevices.swift` (CoreAudio list/get/set + change listeners) → `Settings.swift` (persist device UIDs) →
  `LoginItem.swift` (SMAppService on 13+, LaunchAgent on 11–12) → rewrite `AppDelegate.swift` (click handling, menu, icon) →
  app icon → version 1.0.0 → build `.dmg` → update README/site/decisions.
- **Assumptions:** Devices are stored by UID (stable across reboots/replugging), not by numeric ID. Icon is chosen by
  device name (headphones/AirPods/headset → headphones symbol, otherwise speaker). First launch pre-selects the current output as A.
- **Risks:** macOS 11–12 login-item path can't be tested on this Mac (macOS 26). Screenshots need the user's screen.
- **Success criteria:** clean release build; app launches; toggling changes the system output (verified via CoreAudio);
  right-click menu lists real devices; launch at login registers/unregisters; `.dmg` built.

## Next Tasks
- [ ] **User:** hands-on test of the menu bar UI (left-click toggle, right-click menu, Launch at Login, About, links)
- [ ] **User:** test install from the `.dmg` + Gatekeeper "Open Anyway" flow
- [ ] Enable GitHub Pages from `/docs` (after first push)
- [ ] First GitHub Release

## Open Questions
- None right now.

## Recently Completed
- 2026-11-29: Added `CHANGELOG.md` with the 1.0.0 entry.
- 2026-11-29: Website updated with app icon, menu bar icon explainer, and right-click menu screenshot.
- 2026-11-29: v1.0.0 implemented: CoreAudio device list/switch (verified switching and restoring on this Mac),
  left/right-click handling, device menus with swap and "not connected" handling, Launch at Login, About and links,
  app icon (`scripts/make-icon.swift`), `exports/AudioSwitcher-1.0.0.dmg` built. README and site updated.
- 2026-11-29: Confirmed app name "Audio Switcher", repo URL `github.com/pbeens/macos-audio-switcher`, and launch at login for v1.
- 2026-11-29: Project structure initialized; scaffold app builds and launches as a
  menu bar icon with a Quit menu; site starter in `docs/`.
