import XCTest
@testable import Artora
final class FinalCatalogTests: XCTestCase {
 func testCatalogTarget() { XCTAssertGreaterThanOrEqual(LessonCatalog.lessons.count,50); XCTAssertEqual(Set(LessonCatalog.lessons.map(\.id)).count,LessonCatalog.lessons.count) }
 @MainActor func testFinalPaths() { for lesson in FinalLessons.lessons { let paths = FinalIllustrations.paths(for:lesson.id); XCTAssertEqual(paths.count,lesson.steps.count); XCTAssertTrue(paths.allSatisfy { !$0.isEmpty }) } }
 @MainActor func testAppleSixStages() {
    let lesson = FinalLessons.lessons.first { $0.id == "apple" }
    XCTAssertEqual(lesson?.steps.count, 6)
    XCTAssertEqual(FinalIllustrations.paths(for: "apple").count, 6)
    XCTAssertEqual(IllustrationStroke.role(lessonID: "apple", step: 0), .construction)
    XCTAssertTrue(ShadingRenderer.supports("apple"))
 }
 @MainActor func testNatureSixStages() {
    for id in ["flower", "mushroom"] {
        XCTAssertEqual(FinalLessons.lessons.first { $0.id == id }?.steps.count, 6)
        XCTAssertEqual(FinalIllustrations.paths(for: id).count, 6)
        XCTAssertEqual(IllustrationStroke.role(lessonID: id, step: 0), .construction)
    }
 }
 @MainActor func testInvalidCommands() { XCTAssertTrue(FinalIllustrations.draw("M 10").isEmpty); XCTAssertTrue(FinalIllustrations.draw("X").isEmpty) }
}
