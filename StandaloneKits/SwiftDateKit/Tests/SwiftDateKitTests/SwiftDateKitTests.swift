import Foundation
import XCTest
import SwiftDateKit

final class SwiftDateKitTests: XCTestCase {
    private func cal(_ zone: String) throws -> CalendarDays {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = try XCTUnwrap(TimeZone(identifier: zone))
        return CalendarDays(calendar: calendar)
    }
    private func date(_ kit: CalendarDays, _ y: Int, _ m: Int, _ d: Int, _ h: Int = 12) throws -> Date {
        try XCTUnwrap(kit.calendar.date(from: DateComponents(year: y, month: m, day: d, hour: h)))
    }
    func testLeapDay() throws {
        let kit = try cal("UTC")
        let feb28 = try date(kit, 2024, 2, 28)
        let feb29 = try date(kit, 2024, 2, 29)
        XCTAssertEqual(kit.adding(1, to: feb28), feb29)
    }
    func testSignedDifference() throws {
        let kit = try cal("Asia/Tashkent")
        let a = try date(kit, 2026, 1, 1)
        let b = try date(kit, 2026, 1, 3)
        XCTAssertEqual(kit.dayDifference(from: a, to: b), 2)
        XCTAssertEqual(kit.dayDifference(from: b, to: a), -2)
    }
    func testCrossesLocalMidnight() throws {
        let kit = try cal("UTC")
        let a = try date(kit, 2026, 1, 1, 23)
        let b = try date(kit, 2026, 1, 2, 0)
        XCTAssertFalse(kit.isSameDay(a,b))
        XCTAssertEqual(kit.dayDifference(from: a, to: b), 1)
    }
    func testDSTDayLength() throws {
        let kit = try cal("America/New_York")
        let spring = try date(kit, 2025, 3, 9)
        let autumn = try date(kit, 2025, 11, 2)
        XCTAssertEqual(try XCTUnwrap(kit.dayBounds(containing: spring)).duration, 23 * 3600)
        XCTAssertEqual(try XCTUnwrap(kit.dayBounds(containing: autumn)).duration, 25 * 3600)
        XCTAssertEqual(kit.dayDifference(from: spring, to: try XCTUnwrap(kit.adding(1, to: spring))), 1)
    }
}
