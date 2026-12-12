import XCTest
import SwiftUI
@testable import Artora

final class ArchitectureStrokeMigrationTests: XCTestCase {
    func testArchitectureStagesConvert() {
        XCTAssertEqual(ArchitectureIllustrations.ids.count, 6)
        for id in ArchitectureIllustrations.ids {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            XCTAssertEqual(IllustrationStroke.role(lessonID: id, step: 0), .construction)
            for (index, path) in paths.enumerated() where index > 0 {
                let role = IllustrationStroke.role(lessonID: id, step: index)
                let strokes = PathStrokeAdapter.strokes(from: path, width: Double(role.width), opacity: 0.85 * role.opacity)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
            }
        }
    }

    func testPerspectiveBoundaryEndpoints() {
        let path = Path { p in
            p.move(to: CGPoint(x: 0, y: 0))
            p.addLine(to: CGPoint(x: 240, y: 240))
        }
        let strokes = PathStrokeAdapter.strokes(from: path)
        XCTAssertEqual(strokes.count, 1)
        XCTAssertEqual(strokes.first?.samples.first?.x, 0)
        XCTAssertEqual(strokes.first?.samples.last?.x, 240)
        XCTAssertEqual(strokes.first?.samples.last?.y, 240)
    }
}
