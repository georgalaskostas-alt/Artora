import XCTest
@testable import Artora
final class ExpandedCatalogTests: XCTestCase {
 func testUniqueIDs() { XCTAssertEqual(Set(LessonCatalog.lessons.map(\.id)).count, LessonCatalog.lessons.count) }
 func testExpandedContent() { XCTAssertEqual(ExpandedLessons.lessons.count, 6); XCTAssertTrue(ExpandedLessons.lessons.allSatisfy { $0.steps.count == 3 && $0.steps.allSatisfy { !$0.instructionEN.isEmpty && !$0.instructionEL.isEmpty } }) }
}
