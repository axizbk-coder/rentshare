import Foundation
import XCTest
import RentalAvailability

final class RentalAvailabilityTests: XCTestCase {
    private func period(_ start: TimeInterval, _ end: TimeInterval) throws -> RentalPeriod {
        try RentalPeriod(start: Date(timeIntervalSince1970: start), end: Date(timeIntervalSince1970: end))
    }

    func testRejectsZeroAndReversedBounds() {
        XCTAssertThrowsError(try period(10, 10)) { error in
            XCTAssertEqual(error as? RentalPeriodError, .invalidBounds)
        }
        XCTAssertThrowsError(try period(11, 10))
    }

    func testRejectsNonFiniteBounds() {
        XCTAssertThrowsError(try period(0, .infinity))
    }

    func testAdjacentBookingsDoNotOverlap() throws {
        let left = try period(0, 10)
        let right = try period(10, 20)
        XCTAssertFalse(left.overlaps(right))
        XCTAssertTrue(RentalAvailability.isAvailable(right, excluding: [left]))
    }

    func testOverlapIsSymmetric() throws {
        let a = try period(0, 15)
        let b = try period(10, 20)
        XCTAssertTrue(a.overlaps(b))
        XCTAssertTrue(b.overlaps(a))
        XCTAssertFalse(RentalAvailability.isAvailable(b, excluding: [a]))
    }

    func testEmptyReservationsLeaveWholeWindowFree() throws {
        let window = try period(0, 100)
        XCTAssertEqual(RentalAvailability.freePeriods(in: window, excluding: []), [window])
    }

    func testClipsAndCoalescesUnsortedOverlaps() throws {
        let window = try period(0, 100)
        let booked = try [period(75, 110), period(20, 40), period(-50, 5),
                          period(35, 50), period(50, 60), period(150, 160)]
        let expected = try [period(5, 20), period(60, 75)]
        XCTAssertEqual(RentalAvailability.freePeriods(in: window, excluding: booked), expected)
    }

    func testFullyBookedWindowReturnsNoGaps() throws {
        let window = try period(10, 20)
        let reservations = try [period(0, 15), period(15, 30)]
        XCTAssertTrue(RentalAvailability.freePeriods(in: window, excluding: reservations).isEmpty)
    }

    func testReservationsTouchingWindowOutsideAreIgnored() throws {
        let window = try period(10, 20)
        let reservations = try [period(0, 10), period(20, 30)]
        XCTAssertEqual(RentalAvailability.freePeriods(in: window, excluding: reservations), [window])
    }
}
