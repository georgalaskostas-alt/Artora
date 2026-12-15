import XCTest
@testable import Artora
final class ObjectCurriculumTests: XCTestCase {
 @MainActor func testObjectStages() {
 XCTAssertEqual(ObjectIllustrations.ids.count, 8)
 for id in ObjectIllustrations.ids {
 XCTAssertEqual(LessonCatalog.lessons.first { $0.id == id }?.steps.count, 6)
 let paths = SketchIllustration.paths(for: id)
 XCTAssertEqual(paths.count, 6)
 XCTAssertTrue(paths.allSatisfy { !$0.isEmpty })
 }
 }
}
