import Foundation
import XCTest
import SwiftQRCodeKit
#if canImport(CoreImage) && canImport(CoreGraphics)
import CoreImage
import CoreGraphics
#endif

final class SwiftQRCodeKitTests: XCTestCase {
    func testUTF8Text() throws {
        let payload = try QRPayload(text: "O‘zbekiston")
        XCTAssertEqual(payload.data, Data("O‘zbekiston".utf8))
    }
    func testEmptyTextRejected() {
        XCTAssertThrowsError(try QRPayload(text: "")) { XCTAssertEqual($0 as? QRPayloadError, .emptyText) }
    }
    func testHTTPURL() throws {
        let url = try XCTUnwrap(URL(string: "https://example.uz/items?q=swift"))
        XCTAssertEqual(try QRPayload(webURL: url).text, url.absoluteString)
    }
    func testRejectsNonWebAndCredentials() throws {
        for value in ["file:///tmp/a","javascript:alert(1)","https://user:pass@example.uz/"] {
            let url = try XCTUnwrap(URL(string: value))
            XCTAssertThrowsError(try QRPayload(webURL: url))
        }
    }
    #if canImport(CoreImage) && canImport(CoreGraphics)
    func testCoreImageScale() throws {
        let payload = try QRPayload(text: "Hello")
        let a = try XCTUnwrap(QRRenderer.image(for: payload, scale: 1))
        let b = try XCTUnwrap(QRRenderer.image(for: payload, scale: 4))
        XCTAssertEqual(b.extent.width, a.extent.width * 4)
        XCTAssertNil(QRRenderer.image(for: payload, scale: 0))
    }
    #endif
}
