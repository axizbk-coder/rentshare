# SwiftCSVKit

Dependency-free CSV parser and writer for Swift.

MIT-licensed, Swift tools 5.9+, iOS 15+/macOS 12+. No external package dependencies.

## Use

This package currently lives under `StandaloneKits/SwiftCSVKit` in the RentShare repository's standalone-kits branch. Clone that branch and open this directory in Xcode, or refer to its checked-out local path through Swift Package Manager.

```swift
.package(path: "StandaloneKits/SwiftCSVKit")
```

Select its library product:

```swift
.product(name: "SwiftCSVKit", package: "SwiftCSVKit")
```

## Example

```swift
import SwiftCSVKit

let rows = try CSVParser.parse("name,city\nAziz,Fergana")
let csv = try CSVWriter.encode(rows, lineEnding: .lf, trailingLineEnding: true)
print(csv)
```

The parser handles quoted separators, escaped double quotes, multiline fields, Unicode and LF/CRLF/CR record endings. The writer quotes special characters and empty fields, round-trips a leading BOM as data, and rejects rows with zero fields. It returns an empty string for an empty table.

CSV quoting is not spreadsheet formula sanitization. If untrusted strings will be opened in a spreadsheet, apply an appropriate spreadsheet-specific safety policy before exporting.

## Tests

Run `swift test` in the package root. The tests use synthetic data and do not contact any service.

## License

MIT. See [LICENSE](LICENSE). Contributions should be focused and include test evidence.
