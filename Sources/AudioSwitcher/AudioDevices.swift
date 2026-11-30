import CoreAudio
import Foundation

/// Element 0. Spelled out because `kAudioObjectPropertyElementMain` needs macOS 12
/// and `...ElementMaster` is deprecated.
private let mainElement = AudioObjectPropertyElement(0)

/// An output-capable audio device. `uid` is stable across reboots and replugging;
/// `id` is only valid for the current session.
struct AudioDevice: Equatable {
    let id: AudioDeviceID
    let uid: String
    let name: String
}

/// Thin wrapper around the CoreAudio HAL calls the app needs.
enum AudioDevices {

    // MARK: Queries

    /// All devices that have output channels and can be the default output.
    static func outputDevices() -> [AudioDevice] {
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDevices,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: mainElement)
        var size: UInt32 = 0
        let system = AudioObjectID(kAudioObjectSystemObject)
        guard AudioObjectGetPropertyDataSize(system, &address, 0, nil, &size) == noErr else { return [] }

        var ids = [AudioDeviceID](repeating: 0, count: Int(size) / MemoryLayout<AudioDeviceID>.size)
        guard AudioObjectGetPropertyData(system, &address, 0, nil, &size, &ids) == noErr else { return [] }

        return ids.compactMap { id in
            guard hasOutput(id), canBeDefaultOutput(id),
                  let uid = stringProperty(id, kAudioDevicePropertyDeviceUID),
                  let name = stringProperty(id, kAudioObjectPropertyName)?
                    .trimmingCharacters(in: .whitespacesAndNewlines) else { return nil }
            return AudioDevice(id: id, uid: uid, name: name)
        }
    }

    /// The device macOS is currently sending audio to.
    static func defaultOutput() -> AudioDevice? {
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioHardwarePropertyDefaultOutputDevice,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: mainElement)
        var id = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        guard AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject),
                                         &address, 0, nil, &size, &id) == noErr, id != 0 else { return nil }
        return outputDevices().first { $0.id == id }
    }

    // MARK: Changes

    /// Makes `device` the default output. Also moves system sounds (alerts) if they
    /// were following the previous default output. Returns true on success.
    @discardableResult
    static func setDefaultOutput(_ device: AudioDevice) -> Bool {
        let previous = getDeviceID(kAudioHardwarePropertyDefaultOutputDevice)
        let previousSystem = getDeviceID(kAudioHardwarePropertyDefaultSystemOutputDevice)

        guard setDeviceID(kAudioHardwarePropertyDefaultOutputDevice, device.id) else { return false }
        if previous != nil, previous == previousSystem {
            setDeviceID(kAudioHardwarePropertyDefaultSystemOutputDevice, device.id)
        }
        return true
    }

    /// Calls `handler` on the main queue whenever the device list or default output changes.
    static func observeChanges(_ handler: @escaping () -> Void) {
        for selector in [kAudioHardwarePropertyDevices, kAudioHardwarePropertyDefaultOutputDevice] {
            var address = AudioObjectPropertyAddress(
                mSelector: selector,
                mScope: kAudioObjectPropertyScopeGlobal,
                mElement: mainElement)
            AudioObjectAddPropertyListenerBlock(AudioObjectID(kAudioObjectSystemObject),
                                                &address, DispatchQueue.main) { _, _ in handler() }
        }
    }

    // MARK: Helpers

    private static func getDeviceID(_ selector: AudioObjectPropertySelector) -> AudioDeviceID? {
        var address = AudioObjectPropertyAddress(
            mSelector: selector,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: mainElement)
        var id = AudioDeviceID(0)
        var size = UInt32(MemoryLayout<AudioDeviceID>.size)
        let status = AudioObjectGetPropertyData(AudioObjectID(kAudioObjectSystemObject),
                                                &address, 0, nil, &size, &id)
        return status == noErr ? id : nil
    }

    @discardableResult
    private static func setDeviceID(_ selector: AudioObjectPropertySelector, _ id: AudioDeviceID) -> Bool {
        var address = AudioObjectPropertyAddress(
            mSelector: selector,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: mainElement)
        var value = id
        return AudioObjectSetPropertyData(AudioObjectID(kAudioObjectSystemObject), &address, 0, nil,
                                          UInt32(MemoryLayout<AudioDeviceID>.size), &value) == noErr
    }

    private static func hasOutput(_ id: AudioDeviceID) -> Bool {
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyStreams,
            mScope: kAudioDevicePropertyScopeOutput,
            mElement: mainElement)
        var size: UInt32 = 0
        return AudioObjectGetPropertyDataSize(id, &address, 0, nil, &size) == noErr && size > 0
    }

    private static func canBeDefaultOutput(_ id: AudioDeviceID) -> Bool {
        var address = AudioObjectPropertyAddress(
            mSelector: kAudioDevicePropertyDeviceCanBeDefaultDevice,
            mScope: kAudioDevicePropertyScopeOutput,
            mElement: mainElement)
        var value: UInt32 = 0
        var size = UInt32(MemoryLayout<UInt32>.size)
        return AudioObjectGetPropertyData(id, &address, 0, nil, &size, &value) == noErr && value != 0
    }

    private static func stringProperty(_ id: AudioObjectID, _ selector: AudioObjectPropertySelector) -> String? {
        var address = AudioObjectPropertyAddress(
            mSelector: selector,
            mScope: kAudioObjectPropertyScopeGlobal,
            mElement: mainElement)
        var value: Unmanaged<CFString>?
        var size = UInt32(MemoryLayout<Unmanaged<CFString>?>.size)
        guard AudioObjectGetPropertyData(id, &address, 0, nil, &size, &value) == noErr,
              let string = value?.takeRetainedValue() else { return nil }
        return string as String
    }
}
