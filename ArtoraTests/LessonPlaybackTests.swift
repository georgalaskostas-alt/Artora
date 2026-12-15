import XCTest
@testable import Artora

final class LessonPlaybackTests: XCTestCase {
    func testNormalAndDoubleSpeed() {
        XCTAssertEqual(LessonPlayback.advance(0, elapsed: 1.2, speed: 1), 0.5, accuracy: 0.0001)
        XCTAssertEqual(LessonPlayback.advance(0, elapsed: 1.2, speed: 2), 1)
    }
    func testBounds() {
        XCTAssertEqual(LessonPlayback.advance(0.9, elapsed: 2, speed: 1), 1)
        XCTAssertEqual(LessonPlayback.advance(0.4, elapsed: -1, speed: 1), 0.4)
        XCTAssertEqual(LessonPlayback.advance(0, elapsed: 2.4, speed: 0.5), 0.5)
    }
    func testInvalidInput() {
        XCTAssertEqual(LessonPlayback.advance(.nan, elapsed: 1, speed: 1), 0)
    }
}
