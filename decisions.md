# Decisions

Dated record of consequential project decisions. Newest first. Current code and
newer explicit instructions take precedence over stale entries.

## 2026-11-30 — Adopt the Peter Beens Website Standard (`DESIGN.md`)
- **Decision:** The site follows `DESIGN.md` (version `alpha`) as a software/product site: warm paper/charcoal/clay
  tokens, Space Grotesk, light/dark toggle with saved preference, compact Buy Me a Coffee link in the header.
  Styles moved to `docs/assets/css/site.css`; theme logic in `docs/assets/js/theme.js`.
- **Context:** Keeps all of the user's sites visually related and maintainable to one standard.
- **Alternatives:** Keep the original blue, system-font page; inline the CSS/JS in `index.html`.
- **Details:** Space Grotesk loads from Google Fonts (system font fallback). The yellow Buy Me a Coffee image was
  replaced by an on-palette icon + text link. The app icon's gradient is a documented exception in `DESIGN.local.md`.
- **Revisit if:** `DESIGN.md` changes materially, or the site needs to avoid third-party font requests.

## 2026-11-29 — Launch at login: SMAppService on 13+, LaunchAgent on 11–12
- **Decision:** Use `SMAppService.mainApp` on macOS 13+; on 11–12 write `~/Library/LaunchAgents/io.github.pbeens.audioswitcher.launcher.plist` that runs `open` on the app.
- **Context:** `SMAppService` is macOS 13+; the older `SMLoginItemSetEnabled` needs a separate helper app bundle.
- **Alternatives:** LaunchAgent on all versions (shows as a background item, not a login item, on 13+); helper app.
- **Revisit if:** minimum macOS is raised to 13 (drop the LaunchAgent path).

## 2026-11-29 — Store devices by CoreAudio UID; icon chosen by device name
- **Decision:** Persist the two devices by `kAudioDevicePropertyDeviceUID` (plus name for display). The menu bar icon is headphones when the current device name suggests headphones (headphone/AirPods/headset/buds…), otherwise a speaker.
- **Context:** Numeric device IDs change across reboots and replugging; UIDs don't. CoreAudio has no reliable "is headphones" flag across USB/Bluetooth devices.
- **Alternatives:** Let users assign an icon per slot (more UI); show "1"/"2" badges.
- **Revisit if:** users report wrong icons for their devices.

## 2026-11-29 — Swift Package + build script instead of an Xcode project
- **Decision:** Build with SwiftPM (`Package.swift`) and assemble the `.app` in `scripts/build-app.sh`.
- **Context:** Keeps the repo text-only and buildable from the terminal by humans and agents; no `.xcodeproj` merge noise.
- **Alternatives:** Xcode project (GUI-friendly, but binary-ish project file and requires full Xcode).
- **Revisit if:** we need asset catalogs, entitlements, or extensions that SwiftPM handles poorly.

## 2026-11-29 — AppKit `NSStatusItem`, minimum macOS 11, arm64 only
- **Decision:** Use AppKit `NSStatusItem` with CoreAudio; deployment target macOS 11 Big Sur; Apple Silicon only.
- **Context:** macOS 11 is the first OS on Apple Silicon (M1, Nov 2020), so this covers every Apple Silicon Mac. SwiftUI `MenuBarExtra` needs macOS 13 and can't distinguish left- vs right-click.
- **Alternatives:** SwiftUI `MenuBarExtra` (macOS 13+); universal binary including Intel (untestable here).
- **Revisit if:** dropping old macOS versions, or users request Intel support.

## 2026-11-29 — Unsigned (ad-hoc) distribution via GitHub Releases `.dmg`
- **Decision:** Ad-hoc sign, no notarization; ship a `.dmg` on GitHub Releases. Document the Gatekeeper "Open Anyway" step.
- **Context:** No paid Apple Developer account. Apple Silicon requires at least an ad-hoc signature to run.
- **Alternatives:** Developer ID + notarization (paid); Homebrew cask (Homebrew is phasing out unsigned casks).
- **Revisit if:** an Apple Developer account becomes available.

## 2026-11-29 — Hand-written site directly in `docs/`
- **Decision:** The GitHub Pages site is plain HTML/CSS edited directly in `docs/`.
- **Context:** The site is a single simple page; a build step would add tooling with no benefit. This is a deliberate exception to the initializer's "`docs/` is generated output only" rule.
- **Alternatives:** Source in `site/` published by a GitHub Action; Quarto.
- **Revisit if:** the site grows to multiple pages or needs templating.

## 2026-11-29 — Donationware via Buy Me a Coffee
- **Decision:** Free MIT-licensed app; optional support via buymeacoffee.com/pbeens, linked from the site and README.
- **Revisit if:** licensing or funding model changes.
