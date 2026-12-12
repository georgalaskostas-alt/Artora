import XCTest
@testable import Artora

final class PreparedDrawingCatalogTests: XCTestCase {
    func testPreparedCatalogParity() {
        XCTAssertEqual(PreparedDrawingCatalog.ids.count, 50)
        for id in PreparedDrawingCatalog.ids {
            let stages = PreparedDrawingCatalog.stages(for: id)
            XCTAssertEqual(stages.map { $0.path }, SketchIllustration.paths(for: id))
            for (index, stage) in stages.enumerated() {
                let role = IllustrationStroke.role(lessonID: id, step: index)
                XCTAssertEqual(stage.role, role)
                if role == .construction || (id == "apple" && index >= 4) {
                    XCTAssertTrue(stage.strokes.isEmpty)
                } else if id == "apple" {
                    XCTAssertEqual(stage.strokes, AppleStrokeLesson.strokes(step: index))
                } else {
                    XCTAssertEqual(stage.strokes, PathStrokeAdapter.strokes(from: stage.path, width: Double(role.width), opacity: 0.85 * role.opacity))
                    XCTAssertFalse(stage.strokes.isEmpty)
                }
            }
        }
    }

    func testUnknownLessonDoesNotExpandCatalog() {
        XCTAssertTrue(PreparedDrawingCatalog.stages(for: "unknown-test-id").isEmpty)
        XCTAssertEqual(PreparedDrawingCatalog.ids.count, 50)
    }
}
