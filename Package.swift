// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AudioSwitcher",
    platforms: [.macOS(.v11)],
    targets: [
        .executableTarget(
            name: "AudioSwitcher",
            path: "Sources/AudioSwitcher",
            linkerSettings: [
                .linkedFramework("AppKit"),
                .linkedFramework("CoreAudio"),
            ]
        )
    ]
)
