// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ios-engineering-designsystem",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v27), .macOS(.v27)
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "ios-engineering-designsystem",
            targets: ["ios_engineering_designsystem"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/owlcoding/LoremIpsum-Swift.git",
            from: "0.7.0"
        ),
        .package(
            url: "https://github.com/airbnb/lottie-spm.git",
            from: "4.6.1"
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "ios_engineering_designsystem",
            dependencies: [
                .product(
                    name: "LoremIpsum",
                    package: "LoremIpsum-Swift"
                ),
                .product(
                    name: "Lottie",
                    package: "lottie-spm"
                )
            ],
            resources: [
                .process("Resources")
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "ios_engineering_designsystemTests",
            dependencies: ["ios_engineering_designsystem"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)
