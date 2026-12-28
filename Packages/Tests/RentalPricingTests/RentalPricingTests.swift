import XCTest
import RentalPricing

final class RentalPricingTests: XCTestCase {
    func testQuoteKeepsDepositSeparate() throws {
        let rate = try RentalRate(dailyAmount: 120_000, refundableDeposit: 50_000)
        let quote = try rate.quote(days: 3)
        XCTAssertEqual(quote.days, 3)
        XCTAssertEqual(quote.rentalAmount, 360_000)
        XCTAssertEqual(quote.refundableDeposit, 50_000)
        XCTAssertEqual(quote.totalDue, 410_000)
    }

    func testZeroPriceAndNoDepositAreAllowed() throws {
        let rate = try RentalRate(dailyAmount: 0)
        let quote = try rate.quote(days: 1)
        XCTAssertEqual(quote.totalDue, 0)
    }

    func testNegativeAmountRejected() {
        XCTAssertThrowsError(try RentalRate(dailyAmount: -1)) { error in
            XCTAssertEqual(error as? RentalPricingError, .negativeAmount)
        }
        XCTAssertThrowsError(try RentalRate(dailyAmount: 1, refundableDeposit: -1))
    }

    func testNonpositiveDaysRejected() throws {
        let rate = try RentalRate(dailyAmount: 1)
        XCTAssertThrowsError(try rate.quote(days: 0)) { error in
            XCTAssertEqual(error as? RentalPricingError, .invalidDuration)
        }
        XCTAssertThrowsError(try rate.quote(days: -2))
    }

    func testMultiplicationOverflowThrows() throws {
        let rate = try RentalRate(dailyAmount: .max)
        XCTAssertThrowsError(try rate.quote(days: 2)) { error in
            XCTAssertEqual(error as? RentalPricingError, .arithmeticOverflow)
        }
    }

    func testAdditionOverflowThrows() throws {
        let rate = try RentalRate(dailyAmount: .max, refundableDeposit: 1)
        XCTAssertThrowsError(try rate.quote(days: 1)) { error in
            XCTAssertEqual(error as? RentalPricingError, .arithmeticOverflow)
        }
    }

    func testLargestRepresentableValidValue() throws {
        let rate = try RentalRate(dailyAmount: .max)
        XCTAssertEqual(try rate.quote(days: 1).totalDue, Int64.max)
    }
}
