// swift-tools-version: 6.2.3
import PackageDescription

let package = Package(
    name: "SwiftTut",
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser.git", branch: "main")
    ],
    targets: [
        .executableTarget(
            name: "SwiftTut",
            dependencies: [
                .product(name: "ArgumentParser", package: "swift-argument-parser")
            ]
        )
    ]
)
