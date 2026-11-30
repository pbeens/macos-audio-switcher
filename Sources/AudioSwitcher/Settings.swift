import Foundation

/// A saved device choice. The name is kept so the menu can show a device
/// that is currently unplugged.
struct SavedDevice: Equatable {
    let uid: String
    let name: String
}

/// Persists the two devices the user switches between.
enum Settings {
    private static let defaults = UserDefaults.standard

    static var first: SavedDevice? {
        get { load("first") }
        set { save(newValue, "first") }
    }

    static var second: SavedDevice? {
        get { load("second") }
        set { save(newValue, "second") }
    }

    private static func load(_ key: String) -> SavedDevice? {
        guard let uid = defaults.string(forKey: "\(key)DeviceUID") else { return nil }
        return SavedDevice(uid: uid, name: defaults.string(forKey: "\(key)DeviceName") ?? uid)
    }

    private static func save(_ device: SavedDevice?, _ key: String) {
        defaults.set(device?.uid, forKey: "\(key)DeviceUID")
        defaults.set(device?.name, forKey: "\(key)DeviceName")
    }
}
