# SwiftQRCodeKit

QR payload validation and an optional Apple Core Image renderer.

MIT-licensed, Swift tools 5.9+, iOS 15+/macOS 12+. No external package dependencies.

## Use

After publishing this package as its own repository, use Swift Package Manager:

```swift
.package(url: "https://github.com/axizbk-coder/SwiftQRCodeKit.git", branch: "main")
```

Select the product in your target's dependencies:

```swift
.product(name: "SwiftQRCodeKit", package: "swiftqrcodekit")
```

Until a versioned release exists, review and pin a revision instead of relying on a floating branch for production builds.

## Example

```swift
import SwiftQRCodeKit
let payload = try QRPayload(text: "Salom")
print(payload.data.count)
// On Apple platforms: QRRenderer.image(for: payload, scale: 8)
```

## Tests

Run `swift test` in the package root. The tests use synthetic data and do not contact any service.
The Core Image renderer and its rendering test are available only on Apple platforms; payload tests are cross-platform.

## License

MIT. See [LICENSE](LICENSE). Contributions should be focused and include test evidence.
