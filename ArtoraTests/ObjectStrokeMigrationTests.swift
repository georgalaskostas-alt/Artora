import XCTest
import SwiftUI
@testable import Artora

final class ObjectStrokeMigrationTests: XCTestCase {
    func testObjectStagesConvert() {
        XCTAssertEqual(ObjectIllustrations.ids.count, 8)
        for id in ObjectIllustrations.ids {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            for (index, path) in paths.enumerated() where index > 0 {
                let strokes = PathStrokeAdapter.strokes(from: path)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
                XCTAssertEqual(DrawingTimeline.fractions(strokes: strokes, progress: 1).count, strokes.count)
            }
        }
    }

    func testEllipseRetainsClosedGeometry() {
        let path = Path(ellipseIn: CGRect(x: 20, y: 30, width: 100, height: 60))
        let strokes = PathStrokeAdapter.strokes(from: path)
        guard let first = strokes.first?.samples.first, let last = strokes.last?.samples.last else {
            XCTFail("Ellipse conversion failed")
            return
        }
        XCTAssertEqual(first.x, last.x, accuracy: 0.001)
        XCTAssertEqual(first.y, last.y, accuracy: 0.001)
        XCTAssertGreaterThan(strokes.reduce(0) { $0 + $1.duration }, 2)
    }
}
