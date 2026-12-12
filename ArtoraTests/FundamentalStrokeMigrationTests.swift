import XCTest
import SwiftUI
@testable import Artora

final class FundamentalStrokeMigrationTests: XCTestCase {
    func testFundamentalStagesConvert() {
        XCTAssertEqual(FundamentalIllustrations.ids.count, 8)
        for id in FundamentalIllustrations.ids {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            for (index, path) in paths.enumerated() {
                let role = IllustrationStroke.role(lessonID: id, step: index)
                if FundamentalIllustrations.isGuide(id, index) {
                    XCTAssertEqual(role, .construction)
                    continue
                }
                let strokes = PathStrokeAdapter.strokes(from: path, width: Double(role.width), opacity: 0.85 * role.opacity)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
            }
        }
    }

    func testHatchingOpacityPreserved() {
        let path = Path { p in
            p.move(to: CGPoint(x: 10, y: 10))
            p.addLine(to: CGPoint(x: 20, y: 20))
        }
        let role = IllustrationStroke.hatching
        let strokes = PathStrokeAdapter.strokes(from: path, width: Double(role.width), opacity: 0.85 * role.opacity)
        XCTAssertEqual(strokes.first?.opacity, 0.85 * role.opacity)
        XCTAssertTrue(PathStrokeAdapter.strokes(from: path, opacity: 2).isEmpty)
    }
}
