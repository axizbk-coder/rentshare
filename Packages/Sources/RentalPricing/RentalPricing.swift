public enum RentalPricingError: Error, Equatable, Sendable {
    case negativeAmount
    case invalidDuration
    case arithmeticOverflow
}

/// All amounts are exact integer units of one caller-selected currency/unit.
/// This calculator does not apply taxes, exchange rates, payment fees or discounts.
public struct RentalQuote: Equatable, Sendable {
    public let days: Int64
    public let rentalAmount: Int64
    public let refundableDeposit: Int64
    public let totalDue: Int64
}

public struct RentalRate: Equatable, Sendable {
    public let dailyAmount: Int64
    public let refundableDeposit: Int64

    public init(dailyAmount: Int64, refundableDeposit: Int64 = 0) throws {
        guard dailyAmount >= 0, refundableDeposit >= 0 else {
            throw RentalPricingError.negativeAmount
        }
        self.dailyAmount = dailyAmount
        self.refundableDeposit = refundableDeposit
    }

    /// The caller supplies an already-defined positive number of billable days.
    public func quote(days: Int64) throws -> RentalQuote {
        guard days > 0 else { throw RentalPricingError.invalidDuration }
        let (rent, rentOverflow) = dailyAmount.multipliedReportingOverflow(by: days)
        guard !rentOverflow else { throw RentalPricingError.arithmeticOverflow }
        let (due, dueOverflow) = rent.addingReportingOverflow(refundableDeposit)
        guard !dueOverflow else { throw RentalPricingError.arithmeticOverflow }
        return RentalQuote(
            days: days,
            rentalAmount: rent,
            refundableDeposit: refundableDeposit,
            totalDue: due
        )
    }
}
