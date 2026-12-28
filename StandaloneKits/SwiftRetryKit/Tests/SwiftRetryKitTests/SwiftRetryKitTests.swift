import XCTest
import SwiftRetryKit

final class SwiftRetryKitTests: XCTestCase {
    enum SampleError: Error, Equatable { case temporary, permanent }
    func testCappedSchedule() throws {
        let p = try RetryPolicy(maxAttempts: 5, initialDelay: 100, maxDelay: 300)
        XCTAssertEqual((1...5).map { p.delay(afterFailedAttempt: $0) }, [100, 200, 300, 300, nil])
        XCTAssertNil(p.delay(afterFailedAttempt: 0))
    }
    func testOverflowClamps() throws {
        let p = try RetryPolicy(maxAttempts: 4, initialDelay: 2, maxDelay: 100, multiplier: .max)
        XCTAssertEqual(p.delay(afterFailedAttempt: 2), 100)
    }
    func testInvalidPolicy() {
        XCTAssertThrowsError(try RetryPolicy(maxAttempts: 0, initialDelay: 5, maxDelay: 10))
        XCTAssertThrowsError(try RetryPolicy(maxAttempts: 2, initialDelay: 20, maxDelay: 10))
        XCTAssertThrowsError(try RetryPolicy(maxAttempts: 2, initialDelay: 1, maxDelay: 10, multiplier: 0))
    }
    func testSuccessAfterRetryWithoutWaiting() async throws {
        let p = try RetryPolicy(maxAttempts: 3, initialDelay: 4, maxDelay: 10)
        var attempts = 0
        var delays: [UInt64] = []
        let result = try await RetryExecutor.run(policy: p, sleep: { delays.append($0) }) {
            attempts += 1
            if attempts < 3 { throw SampleError.temporary }
            return 42
        }
        XCTAssertEqual(result, 42)
        XCTAssertEqual(attempts, 3)
        XCTAssertEqual(delays, [4, 8])
    }
    func testNonretryableError() async throws {
        let p = try RetryPolicy(maxAttempts: 3, initialDelay: 1, maxDelay: 1)
        var attempts = 0
        do {
            let _: Int = try await RetryExecutor.run(policy: p, shouldRetry: { _ in false }, sleep: { _ in XCTFail("must not sleep") }) {
                attempts += 1
                throw SampleError.permanent
            }
            XCTFail("expected error")
        } catch {
            XCTAssertEqual(error as? SampleError, .permanent)
        }
        XCTAssertEqual(attempts, 1)
    }
    func testCancellationIsNotRetried() async throws {
        let p = try RetryPolicy(maxAttempts: 3, initialDelay: 1, maxDelay: 1)
        do {
            let _: Int = try await RetryExecutor.run(policy: p, sleep: { _ in XCTFail("must not sleep") }) {
                throw CancellationError()
            }
            XCTFail("expected cancellation")
        } catch {
            XCTAssertTrue(error is CancellationError)
        }
    }
}
