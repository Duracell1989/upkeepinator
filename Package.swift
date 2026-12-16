// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "upkeepinator",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "upkeep", targets: ["Upkeepinator"]),
        .executable(name: "UpkeepinatorNotify", targets: ["UpkeepinatorNotify"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.5.0")
    ],
    targets: [
        .target(name: "NotifierIPC"),
        .executableTarget(
            name: "Upkeepinator",
            dependencies: [
                "NotifierIPC",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            swiftSettings: [.unsafeFlags(["-warnings-as-errors"])]
        ),
        // Resident notification agent - not `upkeep` itself, packaged into
        // UpkeepinatorNotify.app by Scripts/build-notifier-app.sh. Kept in the
        // same package rather than a second repo: it shares NotifierIPC, the
        // icon assets, and the release/tag cadence with the CLI. See Phase 8
        // in the plan doc.
        .executableTarget(
            name: "UpkeepinatorNotify",
            dependencies: ["NotifierIPC"],
            swiftSettings: [.unsafeFlags(["-warnings-as-errors"])]
        ),
        .testTarget(
            name: "UpkeepinatorTests",
            dependencies: ["Upkeepinator"],
            resources: [.copy("Fixtures")]
        ),
    ]
)
