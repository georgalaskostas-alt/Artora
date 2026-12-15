import XCTest
@testable import Artora

final class LearnerPlanTests: XCTestCase {
    func testLevelPreference() {
        let ordered = LearnerPlan.ordered(LessonCatalog.lessons, completed: [], interest: nil, level: 2)
        XCTAssertEqual(ordered.first?.difficulty, 2)
    }
    func testInterestPreference() {
        let ordered = LearnerPlan.ordered(LessonCatalog.lessons, completed: [], interest: .nature, level: 1)
        XCTAssertEqual(ordered.first?.category, .nature)
    }
    func testCompletedExcluded() {
        let ids = Set(LessonCatalog.lessons.map(\.id))
        XCTAssertTrue(LearnerPlan.ordered(LessonCatalog.lessons, completed: ids, interest: nil, level: 1).isEmpty)
    }
}
