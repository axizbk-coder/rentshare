public enum RetryPolicyError: Error, Equatable, Sendable {
    case invalidAttempts
    case invalidDelay
    case invalidMultiplier
}

/// A bounded integer-millisecond exponential backoff. No network or randomness.
public struct RetryPolicy: Equatable, Sendable {
    public let maxAttempts: Int
    public let initialDelay: UInt64
    public let maxDelay: UInt64
    public let multiplier: UInt64

    public init(maxAttempts: Int, initialDelay: UInt64, maxDelay: UInt64, multiplier: UInt64 = 2) throws {
        guard (1...100).contains(maxAttempts) else { throw RetryPolicyError.invalidAttempts }
        guard initialDelay <= maxDelay, maxDelay <= UInt64.max / 1_000_000 else {
            throw RetryPolicyError.invalidDelay
        }
        guard multiplier >= 1 else { throw RetryPolicyError.invalidMultiplier }
        self.maxAttempts = maxAttempts
        self.initialDelay = initialDelay
        self.maxDelay = maxDelay
        self.multiplier = multiplier
    }

    /// Delay after a one-based failed attempt; nil if there are no attempts left.
    public func delay(afterFailedAttempt attempt: Int) -> UInt64? {
        guard attempt >= 1, attempt < maxAttempts else { return nil }
        var delay = initialDelay
        for _ in 1..<attempt {
            let (next, overflow) = delay.multipliedReportingOverflow(by: multiplier)
            if overflow || next >= maxDelay { return maxDelay }
            delay = next
        }
        return delay
    }
}

public enum RetryExecutor {
    /// Retries only when shouldRetry returns true; cancellation is never retried.
    /// Use only for operations that are safe to retry or idempotent.
    public static func run<T>(
        policy: RetryPolicy,
        shouldRetry: (Error) -> Bool = { _ in true },
        sleep: (UInt64) async throws -> Void = { milliseconds in
            try await Task.sleep(nanoseconds: milliseconds * 1_000_000)
        },
        operation: () async throws -> T
    ) async throws -> T {
        var attempt = 1
        while true {
            try Task.checkCancellation()
            do {
                return try await operation()
            } catch {
                if error is CancellationError { throw error }
                try Task.checkCancellation()
                guard shouldRetry(error),
                      let delay = policy.delay(afterFailedAttempt: attempt) else { throw error }
                try await sleep(delay)
                attempt += 1
            }
        }
    }
}
