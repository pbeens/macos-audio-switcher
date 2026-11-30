# Sources

Swift source code for the app, organized as a Swift Package target.

- `AudioSwitcher/` — the single executable target.
  - `main.swift` — entry point; starts the app as a menu bar (accessory) app.
  - `AppDelegate.swift` — menu bar item: click handling, menus, icon.
  - `AudioDevices.swift` — CoreAudio: list outputs, get/set the default output, change notifications.
  - `Settings.swift` — saves the two chosen devices (by UID) in UserDefaults.
  - `LoginItem.swift` — Launch at Login (SMAppService on macOS 13+, LaunchAgent on 11–12).

Conventions:
- Keep CoreAudio device code in `AudioDevices.swift`, separate from menu/UI code.
- Target macOS 11; guard anything newer with `@available`.
- Do not put build output, plists, or images here: bundle files go in [`../packaging/`](../packaging/README.md).

Build with [`../scripts/build-app.sh`](../scripts/README.md), or `swift build` for a quick compile check.
