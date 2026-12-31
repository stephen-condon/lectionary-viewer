// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "LectionaryCore",
    // macOS is here only so the tests run without a simulator.
    platforms: [.iOS("27.0"), .macOS("27.0")],
    products: [
        .library(name: "LectionaryCore", targets: ["LectionaryCore"])
    ],
    targets: [
        .target(name: "LectionaryCore"),
        .testTarget(name: "LectionaryCoreTests", dependencies: ["LectionaryCore"]),
    ]
)
