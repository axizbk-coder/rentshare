// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RentShareKits",
    platforms: [.iOS(.v15), .macOS(.v12)],
    products: [
        .library(name: "RentalAvailability", targets: ["RentalAvailability"]),
        .library(name: "RentalPricing", targets: ["RentalPricing"]),
        .library(name: "TrilingualStrings", targets: ["TrilingualStrings"])
    ],
    targets: [
        .target(name: "RentalAvailability", path: "Packages/Sources/RentalAvailability"),
        .target(name: "RentalPricing", path: "Packages/Sources/RentalPricing"),
        .target(name: "TrilingualStrings", path: "Packages/Sources/TrilingualStrings"),
        .testTarget(name: "RentalAvailabilityTests", dependencies: ["RentalAvailability"], path: "Packages/Tests/RentalAvailabilityTests"),
        .testTarget(name: "RentalPricingTests", dependencies: ["RentalPricing"], path: "Packages/Tests/RentalPricingTests"),
        .testTarget(name: "TrilingualStringsTests", dependencies: ["TrilingualStrings"], path: "Packages/Tests/TrilingualStringsTests")
    ]
)
