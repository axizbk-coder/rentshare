// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftFormKit",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [.library(name: "SwiftFormKit", targets: ["SwiftFormKit"])],
    targets: [
        .target(name: "SwiftFormKit"),
        .testTarget(name: "SwiftFormKitTests", dependencies: ["SwiftFormKit"])
    ]
)
