# SwiftCSVKit

Dependency-free strict CSV parser for Swift.

MIT-licensed, Swift tools 5.9+, iOS 15+/macOS 12+. No external package dependencies.

## Use

After publishing this package as its own repository, use Swift Package Manager:

```swift
.package(url: "https://github.com/axizbk-coder/SwiftCSVKit.git", branch: "main")
```

Select the product in your target's dependencies:

```swift
.product(name: "SwiftCSVKit", package: "swiftcsvkit")
```

Until a versioned release exists, review and pin a revision instead of relying on a floating branch for production builds.

## Example

```swift
import SwiftCSVKit
let rows = try CSVParser.parse("name,city\nAziz,Fergana")
print(rows)
```

## Tests

Run `swift test` in the package root. The tests use synthetic data and do not contact any service.

## License

MIT. See [LICENSE](LICENSE). Contributions should be focused and include test evidence.
