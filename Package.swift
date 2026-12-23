// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "smpte-st-12",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "SMPTE ST 12", targets: ["SMPTE ST 12"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/rate", branch: "main"),
        .package(url: "https://github.com/rule-codes/smpte-st", branch: "main"),
    ],
    targets: [
        .target(
            name: "SMPTE ST 12",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Rate", package: "rate"),
                .product(name: "SMPTE ST", package: "smpte-st"),
            ]
        ),
        .testTarget(
            name: "SMPTE ST 12 Tests",
            dependencies: [
                .target(name: "SMPTE ST 12"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Rate", package: "rate"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
