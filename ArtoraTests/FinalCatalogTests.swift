import XCTest
@testable import Artora
final class FinalCatalogTests: XCTestCase {
 func testCatalogTarget() { XCTAssertGreaterThanOrEqual(LessonCatalog.lessons.count,50); XCTAssertEqual(Set(LessonCatalog.lessons.map(\.id)).count,LessonCatalog.lessons.count) }
 @MainActor func testFinalPaths() { for lesson in FinalLessons.lessons { let paths = FinalIllustrations.paths(for:lesson.id); XCTAssertEqual(paths.count,lesson.steps.count); XCTAssertTrue(paths.allSatisfy { !$0.isEmpty }) } }
 @MainActor func testInvalidCommands() { XCTAssertTrue(FinalIllustrations.draw("M 10").isEmpty); XCTAssertTrue(FinalIllustrations.draw("X").isEmpty) }
}
