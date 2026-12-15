import XCTest
import SwiftUI
@testable import Artora

final class PathStrokeAdapterTests: XCTestCase {
    func testSeparateSubpaths() {
        let path = Path { p in
            p.move(to: CGPoint(x: 10,y: 10))
            p.addLine(to: CGPoint(x: 20,y: 20))
            p.move(to: CGPoint(x: 100,y: 100))
            p.addLine(to: CGPoint(x: 120,y: 120))
        }
        let strokes = PathStrokeAdapter.strokes(from: path)
        XCTAssertEqual(strokes.count, 2)
        XCTAssertEqual(strokes.last?.samples.first?.x, 100)
    }
    func testLeafStages() {
        for path in NatureIllustrations.paths(for: "simple-leaf").dropFirst() {
            let strokes = PathStrokeAdapter.strokes(from: path)
            XCTAssertFalse(strokes.isEmpty)
            XCTAssertTrue(strokes.allSatisfy { $0.isValid })
        }
    }
    func testEmptyPath() {
        XCTAssertTrue(PathStrokeAdapter.strokes(from: Path()).isEmpty)
    }
}
