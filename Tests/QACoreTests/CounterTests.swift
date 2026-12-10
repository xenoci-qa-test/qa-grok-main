import XCTest
@testable import QACore

final class CounterTests: XCTestCase {
    func testIncrement() {
        var c = Counter()
        c.increment()
        c.increment()
        XCTAssertEqual(c.value, 3, "QA: intentional failure for scenario A")
    }

    func testDecrementStopsAtMinimum() {
        var c = Counter(value: 1)
        c.decrement()
        c.decrement()
        XCTAssertEqual(c.value, 0)
    }

    func testReset() {
        var c = Counter(value: 5, minimum: 2)
        c.reset()
        XCTAssertEqual(c.value, 2)
    }
}
