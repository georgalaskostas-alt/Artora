import XCTest
@testable import Artora

final class AppleStrokeLessonTests: XCTestCase {
    func testAuthoredStagesAreValid() {
        for step in 1...3 {
            let strokes = AppleStrokeLesson.strokes(step: step)
            XCTAssertFalse(strokes.isEmpty)
            XCTAssertTrue(strokes.allSatisfy { $0.isValid })
        }
    }
    func testOutlineCloses() {
        let strokes = AppleStrokeLesson.strokes(step: 1)
        XCTAssertEqual(strokes.first?.samples.first?.x, strokes.last?.samples.last?.x)
        XCTAssertEqual(strokes.first?.samples.first?.y, strokes.last?.samples.last?.y)
    }
    func testOnlyOneStrokePartiallyVisible() {
        let fractions = DrawingTimeline.fractions(strokes: AppleStrokeLesson.strokes(step: 1), progress: 0.37)
        XCTAssertEqual(fractions.filter { $0 > 0 && $0 < 1 }.count, 1)
    }
}
