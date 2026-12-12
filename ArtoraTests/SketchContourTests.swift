import XCTest
@testable import Artora

final class SketchContourTests: XCTestCase {
    private func mask(detail: Bool, open: Bool = false) -> SketchMask {
        let n = 64
        let pixels: [UInt8] = (0..<n*n).map { i in
            let x = i%n, y = i/n
            let border = x >= 10 && x <= 50 && y >= 10 && y <= 50 && (x == 10 || x == 50 || y == 10 || y == 50)
            let gap = open && y == 10 && x == 30
            return (border && !gap) || (detail && y == 30 && x >= 20 && x <= 40) ? 0 : 255
        }
        return SketchMask(pixels: pixels, side: n)!
    }
    func testInteriorDetailExcluded() {
        let a = SketchContour.exterior(mask(detail: false))
        let b = SketchContour.exterior(mask(detail: true))
        XCTAssertNotNil(a)
        XCTAssertEqual(a?.ink,b?.ink)
    }
    func testOpenOutlineAbstains() {
        XCTAssertNil(SketchContour.exterior(mask(detail: false, open: true)))
    }
    func testIdenticalExterior() {
        XCTAssertEqual(SketchContour.compare(reference: mask(detail: false), drawing: mask(detail: true))?.referenceCoverage, 1)
    }
}
