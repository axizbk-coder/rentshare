// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftRetryKit",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [.library(name: "SwiftRetryKit", targets: ["SwiftRetryKit"])],
    targets: [
        .target(name: "SwiftRetryKit"),
        .testTarget(name: "SwiftRetryKitTests", dependencies: ["SwiftRetryKit"])
    ]
)
