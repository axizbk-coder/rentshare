# SwiftRetryKit

Bounded async retry policy and deterministic, testable backoff.

MIT-licensed, Swift tools 5.9+, iOS 15+/macOS 12+. No external package dependencies.

## Use

After publishing this package as its own repository, use Swift Package Manager:

```swift
.package(url: "https://github.com/axizbk-coder/SwiftRetryKit.git", branch: "main")
```

Select the product in your target's dependencies:

```swift
.product(name: "SwiftRetryKit", package: "swiftretrykit")
```

Until a versioned release exists, review and pin a revision instead of relying on a floating branch for production builds.

## Example

```swift
import SwiftRetryKit
let policy = try RetryPolicy(maxAttempts: 3, initialDelay: 100, maxDelay: 1000)
print(policy.delay(afterFailedAttempt: 1) as Any)
```

## Tests

Run `swift test` in the package root. The tests use synthetic data and do not contact any service.
Use retries only for idempotent or otherwise safe-to-repeat operations. All delays are in milliseconds.

## License

MIT. See [LICENSE](LICENSE). Contributions should be focused and include test evidence.
