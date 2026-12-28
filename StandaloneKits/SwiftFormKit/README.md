# SwiftFormKit

Lightweight, local form-input shape validation.

MIT-licensed, Swift tools 5.9+, iOS 15+/macOS 12+. No external package dependencies.

## Use

After publishing this package as its own repository, use Swift Package Manager:

```swift
.package(url: "https://github.com/axizbk-coder/SwiftFormKit.git", branch: "main")
```

Select the product in your target's dependencies:

```swift
.product(name: "SwiftFormKit", package: "swiftformkit")
```

Until a versioned release exists, review and pin a revision instead of relying on a floating branch for production builds.

## Example

```swift
import SwiftFormKit
let valid = FormRule.nonBlank("Salom") && FormRule.emailShape("hello@example.uz")
print(valid)
```

## Tests

Run `swift test` in the package root. The tests use synthetic data and do not contact any service.
Validation is deliberately limited to common input shapes; it does not verify identity, deliverability, or server-side security.

## License

MIT. See [LICENSE](LICENSE). Contributions should be focused and include test evidence.
