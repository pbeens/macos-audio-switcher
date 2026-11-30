# scripts

Shared build and maintenance utilities. Run from anywhere; scripts resolve the repo root themselves.

| Script | What it does |
|---|---|
| `build-app.sh` | Release build (arm64) → assembles `exports/Audio Switcher.app` → ad-hoc signs it. |
| `build-app.sh --dmg` | Same, plus `exports/AudioSwitcher-<version>.dmg` for GitHub Releases. |
| `make-icon.swift` | Regenerates `packaging/AppIcon.icns` from SF Symbols. Run `swift scripts/make-icon.swift` from the repo root. |

Requirements: Swift toolchain (Xcode or Command Line Tools). No Apple Developer account
is needed; the app is ad-hoc signed and not notarized (see [`../decisions.md`](../decisions.md)).

Version comes from [`../packaging/Info.plist`](../packaging/README.md). Output goes to
[`../exports/`](../exports/README.md).
