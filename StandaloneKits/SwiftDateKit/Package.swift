// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftDateKit",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [.library(name: "SwiftDateKit", targets: ["SwiftDateKit"])],
    targets: [
        .target(name: "SwiftDateKit"),
        .testTarget(name: "SwiftDateKitTests", dependencies: ["SwiftDateKit"])
    ]
)
