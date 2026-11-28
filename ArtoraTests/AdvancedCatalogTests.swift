import XCTest
@testable import Artora
final class AdvancedCatalogTests: XCTestCase {
 func testAdvancedLevels() { XCTAssertTrue(AdvancedLessons.lessons.allSatisfy { $0.difficulty >= 2 && $0.steps.count >= 3 }); XCTAssertTrue(AdvancedLessons.lessons.contains { $0.difficulty == 3 }) }
 @MainActor func testAdvancedPaths() { for lesson in AdvancedLessons.lessons { let paths = AdvancedIllustrations.paths(for:lesson.id); XCTAssertEqual(paths.count,lesson.steps.count); XCTAssertTrue(paths.allSatisfy { !$0.isEmpty }) } }
}
