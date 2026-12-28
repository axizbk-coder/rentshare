import XCTest
import SwiftCSVKit

final class SwiftCSVKitTests: XCTestCase {
    func testSimpleRecordsAndCRLF() throws {
        XCTAssertEqual(try CSVParser.parse("name,city\r\nAziz,Fergana\r\n"), [["name","city"],["Aziz","Fergana"]])
    }
    func testQuotedCommaAndEscapedQuote() throws {
        XCTAssertEqual(try CSVParser.parse("\"a,b\",\"say \"\"hi\"\"\""), [["a,b","say \"hi\""]])
    }
    func testMultilineQuotedField() throws {
        XCTAssertEqual(try CSVParser.parse("\"a\r\nb\",x\n"), [["a\r\nb","x"]])
    }
    func testEmptyAndTrailingFields() throws {
        XCTAssertEqual(try CSVParser.parse(""), [])
        XCTAssertEqual(try CSVParser.parse(","), [["",""]])
        XCTAssertEqual(try CSVParser.parse("a,\n\n"), [["a",""],[""]])
        XCTAssertEqual(try CSVParser.parse("\"\""), [[""]])
    }
    func testUnicodeBOM() throws {
        XCTAssertEqual(try CSVParser.parse("\u{FEFF}O‘zbek,Привет"), [["O‘zbek","Привет"]])
    }
    func testInvalidQuotes() {
        XCTAssertThrowsError(try CSVParser.parse("ab\"c")) { XCTAssertEqual($0 as? CSVError, .unexpectedQuote) }
        XCTAssertThrowsError(try CSVParser.parse("\"x")) { XCTAssertEqual($0 as? CSVError, .unterminatedQuotedField) }
        XCTAssertThrowsError(try CSVParser.parse("\"x\"y")) { XCTAssertEqual($0 as? CSVError, .unexpectedCharacterAfterClosingQuote) }
    }

    func testWriterEscapesAndRoundTrips() throws {
        let rows = [["name", "notes"], ["Aziz", "comma, quote \" and line\nbreak"], ["", "Привет"]]
        let encoded = try CSVWriter.encode(rows)
        XCTAssertEqual(try CSVParser.parse(encoded), rows)
        XCTAssertTrue(encoded.contains("\"comma, quote \"\" and line\nbreak\""))
    }
    func testWriterLineEndings() throws {
        let rows = [["a"], ["b"]]
        XCTAssertEqual(try CSVWriter.encode(rows), "a\r\nb")
        XCTAssertEqual(try CSVWriter.encode(rows, lineEnding: .lf, trailingLineEnding: true), "a\nb\n")
        XCTAssertEqual(try CSVWriter.encode(rows, lineEnding: .cr), "a\rb")
    }
    func testWriterEmptyRecordsAndFields() throws {
        XCTAssertEqual(try CSVWriter.encode([]), "")
        XCTAssertEqual(try CSVWriter.encode([[""]]), "\"\"")
        XCTAssertEqual(try CSVParser.parse(CSVWriter.encode([[""], ["", ""]])), [[""], ["", ""]])
        XCTAssertThrowsError(try CSVWriter.encode([["ok"], []])) {
            XCTAssertEqual($0 as? CSVWriteError, .emptyRecord(index: 1))
        }
    }
    func testWriterPreservesLeadingBOMInData() throws {
        let rows = [["\u{FEFF}data", "value"]]
        XCTAssertEqual(try CSVParser.parse(CSVWriter.encode(rows)), rows)
    }
}
