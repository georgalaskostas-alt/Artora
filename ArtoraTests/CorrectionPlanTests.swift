import XCTest
@testable import Artora

final class CorrectionPlanTests: XCTestCase {
    private func result(_ r: Double, _ d: Double) -> SketchComparison {
        .init(missing: [], extra: [], referenceCoverage: r, drawingCoverage: d)
    }
    func testPriorityAndLimit() {
        XCTAssertEqual(CorrectionPlan.exercises(result: result(0.6,0.6), tips: [.wider,.balance]), [.proportions,.outline,.cleanup])
    }
    func testRetakeOverrides() {
        XCTAssertEqual(CorrectionPlan.exercises(result: result(0.1,0.8), tips: [.wider]), [.retake])
    }
    func testRecall() {
        XCTAssertEqual(CorrectionPlan.exercises(result: result(0.95,0.95), tips: []), [.recall])
    }
    func testBalanceBeforeDetails() {
        XCTAssertEqual(CorrectionPlan.exercises(result: result(0.8,0.8), tips: [.balance]), [.balance,.details])
    }
}
