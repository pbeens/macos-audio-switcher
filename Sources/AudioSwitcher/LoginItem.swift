import Foundation
import ServiceManagement

/// Launch-at-login support.
/// macOS 13+: `SMAppService.mainApp` (appears under System Settings → General → Login Items).
/// macOS 11–12: a per-user LaunchAgent in ~/Library/LaunchAgents.
enum LoginItem {
    private static let label = (Bundle.main.bundleIdentifier ?? "io.github.pbeens.audioswitcher") + ".launcher"

    private static var agentURL: URL {
        FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/LaunchAgents/\(label).plist")
    }

    static var isEnabled: Bool {
        if #available(macOS 13.0, *) {
            return SMAppService.mainApp.status == .enabled
        }
        return FileManager.default.fileExists(atPath: agentURL.path)
    }

    /// Returns an error message on failure, or nil on success.
    static func setEnabled(_ enabled: Bool) -> String? {
        if #available(macOS 13.0, *) {
            do {
                if enabled {
                    try SMAppService.mainApp.register()
                } else {
                    try SMAppService.mainApp.unregister()
                }
                return nil
            } catch {
                return error.localizedDescription
            }
        }
        return setLaunchAgent(enabled)
    }

    private static func setLaunchAgent(_ enabled: Bool) -> String? {
        let fm = FileManager.default
        do {
            if enabled {
                let plist: [String: Any] = [
                    "Label": label,
                    "ProgramArguments": ["/usr/bin/open", Bundle.main.bundlePath],
                    "RunAtLoad": true,
                ]
                let data = try PropertyListSerialization.data(fromPropertyList: plist, format: .xml, options: 0)
                try fm.createDirectory(at: agentURL.deletingLastPathComponent(), withIntermediateDirectories: true)
                try data.write(to: agentURL)
            } else if fm.fileExists(atPath: agentURL.path) {
                try fm.removeItem(at: agentURL)
            }
            return nil
        } catch {
            return error.localizedDescription
        }
    }
}
