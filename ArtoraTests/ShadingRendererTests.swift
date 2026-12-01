import XCTest
import SwiftUI
@testable import Artora

final class ShadingRendererTests: XCTestCase {
    func testPencilDensityOrder() {
        let values = PencilGrade.allCases.map(\.density)
        XCTAssertEqual(values, values.sorted())
        XCTAssertTrue(values.allSatisfy { (0...1).contains($0) })
    }
    func testHatchBounds() {
        let rect = CGRect(x: 20, y: 95, width: 50, height: 50)
        let path = ShadingRenderer.hatch(in: rect, spacing: 5, crossed: true)
        XCTAssertFalse(path.isEmpty)
        XCTAssertTrue(rect.contains(path.boundingRect))
    }
    func testInvalidSpacingAndUnsupportedLesson() {
        XCTAssertTrue(ShadingRenderer.hatch(in: CGRect(x: 0, y: 0, width: 50, height: 50), spacing: 0, crossed: false).isEmpty)
        XCTAssertFalse(ShadingRenderer.supports("little-cat"))
        XCTAssertTrue(ShadingRenderer.supports("sphere-shading"))
    }
}
