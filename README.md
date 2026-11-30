# Audio Switcher for macOS

A free, open-source menu bar app that switches between two audio outputs with one click,
so you don't have to dig through System Settings.

- **Left-click** the menu bar icon to toggle between your two outputs (e.g. USB audio ↔ headphones).
- **Right-click** (or Control-click) to choose the two outputs, turn on **Launch at Login**, and more.
- The icon shows headphones or a speaker depending on the current output; hover for its name.
- If one of your outputs is unplugged, the menu shows it as "not connected" and switching skips it.

Website: https://pbeens.github.io/macos-audio-switcher/

## Requirements

Apple Silicon Mac, macOS 11 Big Sur or later.

## Install

1. Download the `.dmg` from [Releases](https://github.com/pbeens/macos-audio-switcher/releases/latest).
2. Drag **Audio Switcher** into **Applications** and open it.
3. macOS will block it because it isn't notarized by Apple. Go to
   **System Settings → Privacy & Security** and click **Open Anyway** (one time only).

Terminal alternative: `xattr -dr com.apple.quarantine "/Applications/Audio Switcher.app"`

## Build from source

Requires a Swift toolchain (Xcode or Command Line Tools).

```sh
scripts/build-app.sh         # builds exports/Audio Switcher.app
scripts/build-app.sh --dmg   # also builds exports/AudioSwitcher-<version>.dmg
```

## Feedback

Bugs and ideas: [GitHub Issues](https://github.com/pbeens/macos-audio-switcher/issues).

## Support

Audio Switcher is free. If you find it useful, please consider
[buying me a coffee](https://buymeacoffee.com/pbeens).

## Project layout

| Path | Contents |
|---|---|
| [`Sources/`](Sources/README.md) | Swift source |
| [`packaging/`](packaging/README.md) | `Info.plist` and bundle resources |
| [`scripts/`](scripts/README.md) | Build scripts |
| [`exports/`](exports/README.md) | Build output (git-ignored) |
| [`docs/`](docs/README.md) | Website (GitHub Pages) |
| [`CHANGELOG.md`](CHANGELOG.md) | Release notes |
| [`DESIGN.md`](DESIGN.md) · [`DESIGN.local.md`](DESIGN.local.md) | Website design standard and this site's exceptions |
| [`AGENTS.md`](AGENTS.md) | Instructions for contributors and AI agents |
| [`tasks.md`](tasks.md) · [`decisions.md`](decisions.md) · [`prompts.md`](prompts.md) | Work tracking |

## License

[MIT](LICENSE)
