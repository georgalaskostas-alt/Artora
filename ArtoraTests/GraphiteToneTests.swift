import XCTest
@testable import Artora

final class GraphiteToneTests: XCTestCase {
    func testHighlightAndCoreShadow() {
        XCTAssertEqual(GraphiteTone.apple(x: 86, y: 91), 0)
        XCTAssertGreaterThan(GraphiteTone.apple(x: 170, y: 155), 0.4)
    }
    func testToneBounds() {
        for x in stride(from: 0.0, through: 240, by: 10) {
            for y in stride(from: 0.0, through: 240, by: 10) {
                XCTAssertTrue((0...1).contains(GraphiteTone.apple(x: x, y: y)))
            }
        }
    }
    func testDeterministicGrain() {
        XCTAssertEqual(GraphiteTone.noise(42), GraphiteTone.noise(42))
        XCTAssertNotEqual(GraphiteTone.noise(42), GraphiteTone.noise(43))
        XCTAssertTrue((0...1).contains(GraphiteTone.noise(-1)))
    }
}
