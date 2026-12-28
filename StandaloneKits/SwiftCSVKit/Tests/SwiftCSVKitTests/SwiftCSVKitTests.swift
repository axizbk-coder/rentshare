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
}
