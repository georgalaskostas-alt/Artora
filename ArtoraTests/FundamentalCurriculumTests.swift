import XCTest
@testable import Artora
final class FundamentalCurriculumTests: XCTestCase {
 @MainActor func testFundamentalStages() {
 XCTAssertEqual(FundamentalIllustrations.ids.count, 8)
 for id in FundamentalIllustrations.ids {
 XCTAssertEqual(LessonCatalog.lessons.first { $0.id == id }?.steps.count, 6)
 let paths = SketchIllustration.paths(for: id)
 XCTAssertEqual(paths.count, 6)
 XCTAssertTrue(paths.allSatisfy { !$0.isEmpty })
 XCTAssertEqual(IllustrationStroke.role(lessonID: id, step: 0), .construction)
 }
 XCTAssertTrue(FundamentalIllustrations.isGuide("sphere-shading", 2))
 }
}
