import XCTest
@testable import Artora
final class LandscapeCurriculumTests: XCTestCase {
 @MainActor func testLandscapeStages() {
 XCTAssertEqual(LandscapeIllustrations.ids.count, 6)
 for id in LandscapeIllustrations.ids {
 XCTAssertEqual(LessonCatalog.lessons.first { $0.id == id }?.steps.count, 6)
 let paths = SketchIllustration.paths(for: id)
 XCTAssertEqual(paths.count, 6)
 XCTAssertTrue(paths.allSatisfy { !$0.isEmpty })
 }
 }
 @MainActor func testFullCatalogSixStages() {
 XCTAssertEqual(LessonCatalog.lessons.count, 50)
 for lesson in LessonCatalog.lessons {
 XCTAssertEqual(lesson.steps.count, 6, lesson.id)
 XCTAssertEqual(SketchIllustration.paths(for: lesson.id).count, 6, lesson.id)
 }
 }
}
