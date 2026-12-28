import Foundation

/// Calendar-aware date helpers; the caller controls the calendar and time zone.
public struct CalendarDays: Sendable {
    public let calendar: Calendar

    public init(calendar: Calendar = .current) { self.calendar = calendar }

    /// Adds calendar days instead of a fixed number of seconds.
    public func adding(_ days: Int, to date: Date) -> Date? {
        calendar.date(byAdding: .day, value: days, to: date)
    }

    public func startOfDay(_ date: Date) -> Date {
        calendar.startOfDay(for: date)
    }

    public func isSameDay(_ first: Date, _ second: Date) -> Bool {
        calendar.isDate(first, inSameDayAs: second)
    }

    /// Signed count of local calendar boundaries between two dates.
    public func dayDifference(from start: Date, to end: Date) -> Int? {
        calendar.dateComponents([.day], from: startOfDay(start), to: startOfDay(end)).day
    }

    /// Calendar day bounds, which may span 23 or 25 hours. For half-open checks, use date < interval.end.
    public func dayBounds(containing date: Date) -> DateInterval? {
        calendar.dateInterval(of: .day, for: date)
    }
}
