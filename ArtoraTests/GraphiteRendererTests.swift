import XCTest
@testable import Artora

final class GraphiteRendererTests: XCTestCase {
    func testRepeatableGrain() {
        XCTAssertEqual(GraphiteRenderer.grain(seed: 42), GraphiteRenderer.grain(seed: 42))
        XCTAssertNotEqual(GraphiteRenderer.grain(seed: 42), GraphiteRenderer.grain(seed: 43))
    }
    func testGrainBounds() {
        let dots = GraphiteRenderer.grain(count: 3000)
        XCTAssertEqual(dots.count, 2000)
        XCTAssertTrue(dots.allSatisfy { $0.x >= 0 && $0.x < 240 && $0.y >= 0 && $0.y < 240 && $0.opacity >= 0.015 && $0.opacity <= 0.05 })
        XCTAssertTrue(GraphiteRenderer.grain(count: -1).isEmpty)
    }
}
