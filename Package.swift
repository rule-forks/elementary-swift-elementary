// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "elementary-swift-elementary",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Elementary", targets: ["Elementary"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/html", branch: "main"),
        .package(url: "https://github.com/rule-codes/ownership", branch: "main"),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main", traits: ["Byte"]),
    ],
    targets: [
        .target(
            name: "Elementary",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "HTML", package: "html"),
                .product(name: "Ownership", package: "ownership"),
                .product(name: "Renderer Document", package: "renderer"),
            ]
        ),
        .testTarget(
            name: "ElementaryTests",
            dependencies: [
                .target(name: "Elementary")
            ],
            swiftSettings: [
                .enableUpcomingFeature("ExistentialAny")
            ]
        ),
        .testTarget(
            name: "Elementary Output Tests",
            dependencies: [
                .target(name: "Elementary")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
