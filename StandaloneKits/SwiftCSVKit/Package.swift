// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftCSVKit",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [.library(name: "SwiftCSVKit", targets: ["SwiftCSVKit"])],
    targets: [
        .target(name: "SwiftCSVKit"),
        .testTarget(name: "SwiftCSVKitTests", dependencies: ["SwiftCSVKit"])
    ]
)
