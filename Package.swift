// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "LinkedList",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v13),
        .iOS(.v16),
        .tvOS(.v16),
        .watchOS(.v9)
    ],
    products: [
        .library(name: "LinkedList", targets: ["LinkedList"])
    ],
    dependencies: [
        .package(url: "https://github.com/SwanSuite/SwanCore", from: "1.1.0")
    ],
    targets: [
        .target(
            name: "LinkedList",
            dependencies: [.product(name: "SwanCore", package: "SwanCore")],
            path: "Sources"
        ),
        .testTarget(
            name: "LinkedListTests",
            dependencies: [
                "LinkedList",
                .product(name: "SwanCore", package: "SwanCore")
            ],
            path: "Tests"
        )
    ]
)
