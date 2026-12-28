// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwiftQRCodeKit",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [.library(name: "SwiftQRCodeKit", targets: ["SwiftQRCodeKit"])],
    targets: [
        .target(name: "SwiftQRCodeKit"),
        .testTarget(name: "SwiftQRCodeKitTests", dependencies: ["SwiftQRCodeKit"])
    ]
)
