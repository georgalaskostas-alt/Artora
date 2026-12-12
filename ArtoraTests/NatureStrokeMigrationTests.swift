import XCTest
import SwiftUI
@testable import Artora

final class NatureStrokeMigrationTests: XCTestCase {
    func testNatureStagesConvert() {
        for id in NatureIllustrations.ids.union(["flower", "mushroom"]) {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            for (index, path) in paths.enumerated() where index > 0 {
                let strokes = PathStrokeAdapter.strokes(from: path)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
            }
        }
    }
    func testInvalidGeometryRejectsEntireStage() {
        let path = Path { p in
            p.move(to: CGPoint(x: 10, y: 10))
            p.addLine(to: CGPoint(x: 20, y: 20))
            p.addLine(to: CGPoint(x: 300, y: 20))
        }
        XCTAssertTrue(PathStrokeAdapter.strokes(from: path).isEmpty)
    }
}
