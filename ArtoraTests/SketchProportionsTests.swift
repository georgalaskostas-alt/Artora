import XCTest
@testable import Artora

final class SketchProportionsTests: XCTestCase {
    private func mask(width: Int, height: Int) -> SketchMask {
        let n = 64
        return SketchMask(pixels: (0..<n*n).map { i in
            let x = i%n, y = i/n
            return x >= 5 && x < 5+width && y >= 5 && y < 5+height ? 0 : 255
        }, side: n)!
    }
    private let comparison = SketchComparison(missing: [], extra: [], referenceCoverage: 0.8, drawingCoverage: 0.8)
    func testNarrowerDrawing() {
        XCTAssertEqual(SketchProportions.tips(reference: mask(width: 40,height: 40), drawing: mask(width: 20,height: 40), comparison: comparison), [.wider])
    }
    func testSameProportions() {
        XCTAssertTrue(SketchProportions.tips(reference: mask(width: 40,height: 40), drawing: mask(width: 20,height: 20), comparison: comparison).isEmpty)
    }
    func testRetakeSuppressesTips() {
        XCTAssertTrue(SketchProportions.tips(reference: mask(width: 40,height: 40), drawing: mask(width: 20,height: 40), comparison: .init(missing: [], extra: [], referenceCoverage: 0.1, drawingCoverage: 0.8)).isEmpty)
    }
}
