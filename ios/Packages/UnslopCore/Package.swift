// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "UnslopCore",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [
        .library(name: "UnslopCore", targets: ["UnslopCore"]),
    ],
    targets: [
        .target(name: "UnslopCore"),
        .testTarget(name: "UnslopCoreTests", dependencies: ["UnslopCore"]),
    ]
)
