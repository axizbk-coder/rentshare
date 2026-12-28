# SwiftDateKit

Time-zone and DST-aware calendar-day utilities.

MIT-licensed, Swift tools 5.9+, iOS 15+/macOS 12+. No external package dependencies.

## Use

After publishing this package as its own repository, use Swift Package Manager:

```swift
.package(url: "https://github.com/axizbk-coder/SwiftDateKit.git", branch: "main")
```

Select the product in your target's dependencies:

```swift
.product(name: "SwiftDateKit", package: "swiftdatekit")
```

Until a versioned release exists, review and pin a revision instead of relying on a floating branch for production builds.

## Example

```swift
import Foundation
import SwiftDateKit
let days = CalendarDays()
let tomorrow = days.adding(1, to: Date())
print(tomorrow as Any)
```

## Tests

Run `swift test` in the package root. The tests use synthetic data and do not contact any service.

## License

MIT. See [LICENSE](LICENSE). Contributions should be focused and include test evidence.
