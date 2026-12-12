import XCTest
import SwiftUI
@testable import Artora

final class AnimalStrokeMigrationTests: XCTestCase {
    func testAnimalStagesConvert() {
        XCTAssertEqual(AnimalIllustrations.ids.count, 7)
        for id in AnimalIllustrations.ids {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            for (index, path) in paths.enumerated() where index > 0 {
                let strokes = PathStrokeAdapter.strokes(from: path)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
            }
        }
    }

    func testCurveDurationReflectsTravel() {
        let path = Path { p in
            p.move(to: CGPoint(x: 50, y: 50))
            p.addQuadCurve(to: CGPoint(x: 50, y: 50), control: CGPoint(x: 150, y: 150))
        }
        let strokes = PathStrokeAdapter.strokes(from: path)
        XCTAssertEqual(strokes.count, 1)
        XCTAssertGreaterThan(strokes.first?.duration ?? 0, 1)
    }
}
