import AppKit

/// Owns the menu bar item.
/// Left-click toggles between the two chosen outputs; right-click (or Control-click)
/// opens the menu for choosing them and for app options.
final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!

    private enum Slot { case first, second }

    private enum Links {
        static let website = URL(string: "https://pbeens.github.io/macos-audio-switcher/")!
        static let issues = URL(string: "https://github.com/pbeens/macos-audio-switcher/issues")!
        static let coffee = URL(string: "https://www.buymeacoffee.com/pbeens")!
    }

    // MARK: Lifecycle

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        if let button = statusItem.button {
            button.target = self
            button.action = #selector(statusItemClicked(_:))
            button.sendAction(on: [.leftMouseUp, .rightMouseUp])
        }

        // First launch: start with the current output as the first choice.
        if Settings.first == nil, let current = AudioDevices.defaultOutput() {
            Settings.first = SavedDevice(uid: current.uid, name: current.name)
        }

        AudioDevices.observeChanges { [weak self] in self?.updateIcon() }
        updateIcon()
    }

    // MARK: Clicks

    @objc private func statusItemClicked(_ sender: NSStatusBarButton) {
        guard let event = NSApp.currentEvent else { return }
        let wantsMenu = event.type == .rightMouseUp || event.modifierFlags.contains(.control)
        if wantsMenu || !isConfigured {
            showMenu()
        } else {
            toggle()
        }
    }

    private var isConfigured: Bool {
        guard let first = Settings.first, let second = Settings.second else { return false }
        return first.uid != second.uid
    }

    /// Switches to whichever of the two devices is not currently active.
    /// If the target is unplugged, falls back to the other device; beeps if neither is available.
    @objc private func toggle() {
        guard isConfigured, let first = Settings.first, let second = Settings.second else {
            showMenu()
            return
        }
        let devices = AudioDevices.outputDevices()
        let currentUID = AudioDevices.defaultOutput()?.uid
        let order = currentUID == first.uid ? [second, first] : [first, second]

        for saved in order where saved.uid != currentUID {
            if let device = devices.first(where: { $0.uid == saved.uid }), AudioDevices.setDefaultOutput(device) {
                updateIcon()
                return
            }
        }
        NSSound.beep()
    }

    // MARK: Icon

    private func updateIcon() {
        guard let button = statusItem?.button else { return }
        let current = AudioDevices.defaultOutput()
        let symbol = current.map { isHeadphones($0.name) } == true ? "headphones" : "speaker.wave.2"

        if let image = NSImage(systemSymbolName: symbol, accessibilityDescription: "Audio Switcher") {
            image.isTemplate = true
            button.image = image
            button.title = ""
        } else {
            button.image = nil
            button.title = "♪"
        }
        button.toolTip = "Audio Switcher — \(current?.name ?? "No output")\nClick to switch · Right-click for options"
    }

    private func isHeadphones(_ name: String) -> Bool {
        let n = name.lowercased()
        return ["headphone", "airpods", "headset", "earbud", "earphone", "buds", "beats"].contains { n.contains($0) }
    }

    // MARK: Menu

    private func showMenu() {
        statusItem.menu = buildMenu()
        statusItem.button?.performClick(nil)   // opens the menu and blocks until it closes
        statusItem.menu = nil                  // restore custom left-click handling
    }

    private func buildMenu() -> NSMenu {
        let menu = NSMenu()
        let devices = AudioDevices.outputDevices()
        let current = AudioDevices.defaultOutput()

        let nowItem = NSMenuItem(title: "Output: \(current?.name ?? "None")", action: nil, keyEquivalent: "")
        nowItem.isEnabled = false
        menu.addItem(nowItem)

        if isConfigured, let first = Settings.first, let second = Settings.second {
            let target = current?.uid == first.uid ? second : first
            menu.addItem(item("Switch to \(target.name)", #selector(toggle)))
        } else {
            let hint = NSMenuItem(title: "Choose two outputs below to start switching", action: nil, keyEquivalent: "")
            hint.isEnabled = false
            menu.addItem(hint)
        }

        menu.addItem(.separator())
        menu.addItem(deviceSubmenu("First Output", slot: .first, saved: Settings.first, devices: devices))
        menu.addItem(deviceSubmenu("Second Output", slot: .second, saved: Settings.second, devices: devices))

        menu.addItem(.separator())
        let login = item("Launch at Login", #selector(toggleLaunchAtLogin))
        login.state = LoginItem.isEnabled ? .on : .off
        menu.addItem(login)

        menu.addItem(.separator())
        menu.addItem(item("About Audio Switcher", #selector(showAbout)))
        menu.addItem(item("Website…", #selector(openWebsite)))
        menu.addItem(item("Report an Issue…", #selector(openIssues)))
        menu.addItem(item("Buy Me a Coffee…", #selector(openCoffee)))

        menu.addItem(.separator())
        menu.addItem(NSMenuItem(title: "Quit Audio Switcher",
                                action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q"))
        return menu
    }

    private func item(_ title: String, _ action: Selector) -> NSMenuItem {
        let item = NSMenuItem(title: title, action: action, keyEquivalent: "")
        item.target = self
        return item
    }

    private func deviceSubmenu(_ title: String, slot: Slot, saved: SavedDevice?, devices: [AudioDevice]) -> NSMenuItem {
        let parent = NSMenuItem(title: title, action: nil, keyEquivalent: "")
        let submenu = NSMenu()

        for device in devices {
            let entry = item(device.name, #selector(chooseDevice(_:)))
            entry.representedObject = (slot, SavedDevice(uid: device.uid, name: device.name))
            entry.state = device.uid == saved?.uid ? .on : .off
            submenu.addItem(entry)
        }
        if let saved = saved, !devices.contains(where: { $0.uid == saved.uid }) {
            let missing = NSMenuItem(title: "\(saved.name) (not connected)", action: nil, keyEquivalent: "")
            missing.state = .on
            missing.isEnabled = false
            submenu.addItem(missing)
        }
        if submenu.items.isEmpty {
            let none = NSMenuItem(title: "No output devices found", action: nil, keyEquivalent: "")
            none.isEnabled = false
            submenu.addItem(none)
        }

        parent.title = "\(title): \(saved?.name ?? "Not set")"
        parent.submenu = submenu
        return parent
    }

    @objc private func chooseDevice(_ sender: NSMenuItem) {
        guard let (slot, device) = sender.representedObject as? (Slot, SavedDevice) else { return }
        // Picking the device already used by the other slot swaps the two.
        switch slot {
        case .first:
            if Settings.second?.uid == device.uid { Settings.second = Settings.first }
            Settings.first = device
        case .second:
            if Settings.first?.uid == device.uid { Settings.first = Settings.second }
            Settings.second = device
        }
        updateIcon()
    }

    // MARK: Options

    @objc private func toggleLaunchAtLogin() {
        if let error = LoginItem.setEnabled(!LoginItem.isEnabled) {
            NSApp.activate(ignoringOtherApps: true)
            let alert = NSAlert()
            alert.messageText = "Couldn't change Launch at Login"
            alert.informativeText = error
            alert.runModal()
        }
    }

    @objc private func showAbout() {
        NSApp.activate(ignoringOtherApps: true)
        let credits = NSAttributedString(
            string: "Free and open source (MIT).\nSwitch audio outputs from the menu bar.",
            attributes: [.font: NSFont.systemFont(ofSize: NSFont.smallSystemFontSize)])
        NSApp.orderFrontStandardAboutPanel(options: [.credits: credits])
    }

    @objc private func openWebsite() { NSWorkspace.shared.open(Links.website) }
    @objc private func openIssues() { NSWorkspace.shared.open(Links.issues) }
    @objc private func openCoffee() { NSWorkspace.shared.open(Links.coffee) }
}
