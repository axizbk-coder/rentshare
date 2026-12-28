import Foundation

public enum RentalPeriodError: Error, Equatable, Sendable {
    case invalidBounds
}

/// A finite, nonempty half-open interval [start, end).
/// A booking ending at the exact start of another booking does not conflict.
public struct RentalPeriod: Hashable, Sendable {
    public let start: Date
    public let end: Date

    public init(start: Date, end: Date) throws {
        guard start.timeIntervalSinceReferenceDate.isFinite,
              end.timeIntervalSinceReferenceDate.isFinite,
              start < end else {
            throw RentalPeriodError.invalidBounds
        }
        self.start = start
        self.end = end
    }

    public func overlaps(_ other: RentalPeriod) -> Bool {
        start < other.end && other.start < end
    }
}

public enum RentalAvailability {
    public static func isAvailable(
        _ requested: RentalPeriod,
        excluding reservations: [RentalPeriod]
    ) -> Bool {
        !reservations.contains { requested.overlaps($0) }
    }

    /// Returns nonoverlapping, chronological free periods contained in window.
    public static func freePeriods(
        in window: RentalPeriod,
        excluding reservations: [RentalPeriod]
    ) -> [RentalPeriod] {
        var cursor = window.start
        var result: [RentalPeriod] = []
        let sorted = reservations.sorted {
            $0.start == $1.start ? $0.end < $1.end : $0.start < $1.start
        }
        for reservation in sorted {
            if reservation.end <= cursor { continue }
            if reservation.start >= window.end { break }
            let busyStart = max(reservation.start, window.start)
            let busyEnd = min(reservation.end, window.end)
            if busyStart > cursor,
               let gap = try? RentalPeriod(start: cursor, end: busyStart) {
                result.append(gap)
            }
            cursor = max(cursor, busyEnd)
            if cursor >= window.end { break }
        }
        if cursor < window.end,
           let tail = try? RentalPeriod(start: cursor, end: window.end) {
            result.append(tail)
        }
        return result
    }
}
