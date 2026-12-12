import XCTest
@testable import Artora

final class RegionalSketchCoachTests: XCTestCase {
    func testRegionalFocus() {
        var mask = Array(repeating: false, count: 81)
        for i in [0,1,2,9,10,11] { mask[i] = true }
        let result = SketchComparison(missing: mask, extra: Array(repeating: false, count: 81), referenceCoverage: 0.7, drawingCoverage: 0.9)
        XCTAssertEqual(RegionalSketchCoach.focus(result), [.init(row: 0, column: 0, count: 6, missing: true)])
    }
    func testAbstention() {
        let mask = Array(repeating: true, count: 81)
        XCTAssertTrue(RegionalSketchCoach.focus(.init(missing: mask, extra: mask, referenceCoverage: 0.1, drawingCoverage: 0.9)).isEmpty)
    }
    func testMalformedMask() {
        XCTAssertTrue(RegionalSketchCoach.focus(.init(missing: [true], extra: [], referenceCoverage: 0.8, drawingCoverage: 0.8)).isEmpty)
    }
}
