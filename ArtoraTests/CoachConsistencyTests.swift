import XCTest
@testable import Artora

final class CoachConsistencyTests: XCTestCase {
    private func result(_ r: Double, _ d: Double) -> SketchComparison {
        .init(missing: [], extra: [], referenceCoverage: r, drawingCoverage: d)
    }
    func testDecisionMatrix() {
        let values = [0.0,0.24,0.25,0.74,0.75,0.89,0.9,1.0]
        for r in values {
            for d in values {
                for c in values {
                    let overall = result(r,d), contour = result(c,c)
                    let advice = SketchCoach.advice(for: overall, contour: contour)
                    let plan = CorrectionPlan.exercises(result: overall, tips: [], contour: contour)
                    XCTAssertEqual(advice.contains(.outline),plan.contains(.outline))
                    XCTAssertEqual(advice == [.retake],plan == [.retake])
                    XCTAssertFalse(plan.isEmpty)
                    XCTAssertLessThanOrEqual(plan.count,3)
                    if advice.contains(.practice) { XCTAssertEqual(plan,[.recall]) }
                }
            }
        }
    }
    func testStrongContourWeakDetails() {
        XCTAssertEqual(SketchCoach.advice(for: result(0.6,0.95), contour: result(0.95,0.95)), [.compareDetails])
    }
    func testInvalidContourFallsBack() {
        XCTAssertEqual(SketchCoach.advice(for: result(0.6,0.95), contour: result(.nan,1)), SketchCoach.advice(for: result(0.6,0.95)))
    }
    func testInvalidOverallAbstains() {
        for v in [Double.nan, .infinity, -0.1, 1.1] {
            XCTAssertEqual(SketchCoach.advice(for: result(v,1), contour: result(1,1)), [.retake])
        }
    }
}
