import XCTest
@testable import Artora
final class NatureCurriculumTests: XCTestCase {
 @MainActor func testNatureStages() {
 for id in NatureIllustrations.ids {
 XCTAssertEqual(LessonCatalog.lessons.first { $0.id == id }?.steps.count, 6)
 let paths = SketchIllustration.paths(for: id)
 XCTAssertEqual(paths.count, 6)
 XCTAssertTrue(paths.allSatisfy { !$0.isEmpty })
 XCTAssertEqual(IllustrationStroke.role(lessonID: id, step: 0), .construction)
 }
 }
}
