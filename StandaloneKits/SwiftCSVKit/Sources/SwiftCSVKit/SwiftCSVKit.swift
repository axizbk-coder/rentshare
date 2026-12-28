import Foundation

public enum CSVError: Error, Equatable, Sendable {
    case unexpectedQuote
    case unexpectedCharacterAfterClosingQuote
    case unterminatedQuotedField
}

/// A strict comma-separated record parser supporting quotes, escaped quotes,
/// CRLF/LF/CR record separators, and multiline quoted fields.
public enum CSVParser {
    private enum State: Equatable { case unquoted, quoted, afterQuote }

    public static func parse(_ input: String) throws -> [[String]] {
        var state = State.unquoted
        var records: [[String]] = []
        var row: [String] = []
        var field = ""
        var recordStarted = false
        var skipLF = false
        var first = true

        func finishRecord() {
            row.append(field)
            records.append(row)
            row.removeAll(keepingCapacity: true)
            field = ""
            recordStarted = false
            state = .unquoted
        }

        for scalar in input.unicodeScalars {
            let value = scalar.value
            if first {
                first = false
                if value == 0xFEFF { continue }
            }
            if skipLF {
                skipLF = false
                if value == 10 { continue }
            }

            switch state {
            case .unquoted:
                switch value {
                case 34:
                    guard field.isEmpty else { throw CSVError.unexpectedQuote }
                    state = .quoted
                    recordStarted = true
                case 44:
                    row.append(field)
                    field = ""
                    recordStarted = true
                case 10, 13:
                    finishRecord()
                    skipLF = value == 13
                default:
                    field.unicodeScalars.append(scalar)
                    recordStarted = true
                }
            case .quoted:
                if value == 34 {
                    state = .afterQuote
                } else {
                    field.unicodeScalars.append(scalar)
                }
            case .afterQuote:
                switch value {
                case 34:
                    field.unicodeScalars.append(scalar)
                    state = .quoted
                case 44:
                    row.append(field)
                    field = ""
                    state = .unquoted
                    recordStarted = true
                case 10, 13:
                    finishRecord()
                    skipLF = value == 13
                default:
                    throw CSVError.unexpectedCharacterAfterClosingQuote
                }
            }
        }

        if state == .quoted { throw CSVError.unterminatedQuotedField }
        if recordStarted || !row.isEmpty || !field.isEmpty {
            finishRecord()
        }
        return records
    }
}

public enum CSVWriteError: Error, Equatable, Sendable {
    /// CSV has no representation for a record containing zero fields.
    case emptyRecord(index: Int)
}

public enum CSVLineEnding: String, Sendable {
    case crlf = "\r\n"
    case lf = "\n"
    case cr = "\r"
}

/// Encodes records with standard quote escaping. Empty records are rejected
/// rather than silently changing their shape during parsing.
public enum CSVWriter {
    public static func encode(
        _ records: [[String]],
        lineEnding: CSVLineEnding = .crlf,
        trailingLineEnding: Bool = false
    ) throws -> String {
        var lines: [String] = []
        lines.reserveCapacity(records.count)
        for (index, record) in records.enumerated() {
            guard !record.isEmpty else {
                throw CSVWriteError.emptyRecord(index: index)
            }
            let fields = record.map { field -> String in
                let shouldQuote = field.isEmpty
                    || field.unicodeScalars.first?.value == 0xFEFF
                    || field.unicodeScalars.contains { scalar in
                        scalar.value == 34 || scalar.value == 44
                            || scalar.value == 10 || scalar.value == 13
                    }
                guard shouldQuote else { return field }
                return "\"" + field.replacingOccurrences(of: "\"", with: "\"\"") + "\""
            }
            lines.append(fields.joined(separator: ","))
        }
        guard !lines.isEmpty else { return "" }
        let separator = lineEnding.rawValue
        return lines.joined(separator: separator) + (trailingLineEnding ? separator : "")
    }
}
