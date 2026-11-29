import XCTest
@testable import Artora
final class ProjectCatalogTests: XCTestCase {
 func testProjectIntegration() { XCTAssertTrue(Set(ProjectLessons.lessons.map(\.id)).isSubset(of:Set(LessonCatalog.lessons.map(\.id)))) }
 @MainActor func testProjectPaths() { for lesson in ProjectLessons.lessons { let paths = ProjectIllustrations.paths(for:lesson.id); XCTAssertEqual(paths.count,lesson.steps.count); XCTAssertTrue(paths.allSatisfy { !$0.isEmpty }) } }
}
