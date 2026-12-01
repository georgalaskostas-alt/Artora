import XCTest
@testable import Artora
final class AnimalCurriculumTests: XCTestCase {
 @MainActor func testAnimalStages() {
 XCTAssertEqual(AnimalIllustrations.ids.count, 7)
 for id in AnimalIllustrations.ids {
 XCTAssertEqual(LessonCatalog.lessons.first { $0.id == id }?.steps.count, 6)
 let paths = SketchIllustration.paths(for: id)
 XCTAssertEqual(paths.count, 6)
 XCTAssertTrue(paths.allSatisfy { !$0.isEmpty })
 XCTAssertEqual(IllustrationStroke.role(lessonID: id, step: 0), .construction)
 }
 }
}
