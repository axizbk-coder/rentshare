# RentShareKits

Three small, MIT-licensed, independent Swift library products inspired by real rental-app requirements. They have no external package dependencies and do not contact the RentShare backend. The existing iOS application has not been changed to use them.

| Product | Purpose |
| --- | --- |
| `RentalAvailability` | Conflicts and free gaps for half-open booking intervals. |
| `RentalPricing` | Exact integer-unit rent and refundable deposit calculations with overflow checks. |
| `TrilingualStrings` | Uzbek, Russian and English message selection and deterministic fallback. |

## Install

Swift tools 5.9 or newer. iOS 15+ or macOS 12+. The libraries also use cross-platform Swift/Foundation APIs so they can be tested on Linux. In another Swift package, add this dependency:

```swift
.package(url: "https://github.com/axizbk-coder/rentshare.git", branch: "main")
```
Choose only the products you need in your target dependencies:

```swift
.product(name: "RentalAvailability", package: "rentshare"),
.product(name: "RentalPricing", package: "rentshare"),
.product(name: "TrilingualStrings", package: "rentshare")
```

This uses the development branch until a versioned release is published. Pin a reviewed revision for stable builds.

## Examples

```swift
import Foundation
import RentalAvailability
let start = Date(timeIntervalSince1970: 0)
let booking = try RentalPeriod(start: start, end: start.addingTimeInterval(3600))
let requested = try RentalPeriod(start: start.addingTimeInterval(3600), end: start.addingTimeInterval(7200))
RentalAvailability.isAvailable(requested, excluding: [booking]) // true: adjacent intervals
```

```swift
import RentalPricing
let rate = try RentalRate(dailyAmount: 120_000, refundableDeposit: 50_000)
let quote = try rate.quote(days: 3)
print(quote.rentalAmount)      // 360000
print(quote.refundableDeposit) // 50000
print(quote.totalDue)          // 410000
```

```swift
import TrilingualStrings
let greeting = LocalizedText(uz: "Salom", ru: "Привет", en: "Hello")
greeting.resolve(localeIdentifier: "uz-Latn-UZ") // Optional("Salom")
```

## Tests

From the repository root, run `swift test`. Tests use synthetic values only; no credentials, accounts or external services are required. See `Packages/Tests/`.

## Contribution

Read [CONTRIBUTING.md](../CONTRIBUTING.md). Propose real improvements via GitHub Issues and submit focused PRs with test evidence. Please preserve the [MIT license](../LICENSE).
