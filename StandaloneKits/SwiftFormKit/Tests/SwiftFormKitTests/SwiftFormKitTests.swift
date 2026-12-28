import XCTest
import SwiftFormKit

final class SwiftFormKitTests: XCTestCase {
    func testNonBlank() {
        XCTAssertFalse(FormRule.nonBlank(" \n\t"))
        XCTAssertTrue(FormRule.nonBlank("Salom"))
    }
    func testGraphemeLength() {
        XCTAssertTrue(FormRule.length("👨‍👩‍👧‍👦", in: 1...1))
        XCTAssertFalse(FormRule.length("ab", in: 1...1))
    }
    func testAllowedValues() {
        XCTAssertTrue(FormRule.oneOf("uz", allowed: ["uz","ru","en"]))
        XCTAssertFalse(FormRule.oneOf("de", allowed: ["uz","ru","en"]))
    }
    func testEmailShape() {
        XCTAssertTrue(FormRule.emailShape("a+b@example.uz"))
        for value in ["a@@example.uz","a@localhost","a@.uz","a@-a.uz","a b@example.uz","a@例子.uz"] {
            XCTAssertFalse(FormRule.emailShape(value), value)
        }
    }
    func testInternationalPhoneShape() {
        XCTAssertTrue(FormRule.internationalPhoneShape("+998901234567"))
        for value in ["998901234567","+0123","+1","+12 345","+١٢٣","+1234567890123456"] {
            XCTAssertFalse(FormRule.internationalPhoneShape(value), value)
        }
    }
}
