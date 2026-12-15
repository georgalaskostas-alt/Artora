import XCTest
@testable import Artora
final class SpecialtyCatalogTests: XCTestCase {
 func testSpecialtyCategories() { for category in [LessonCategory.portraits,.architecture,.landscapes] { XCTAssertGreaterThanOrEqual(LessonCatalog.lessons.filter { $0.category == category }.count, 2) } }
 func testStableIDs() { XCTAssertTrue(Set(["portrait","eye-study","archway","lake"]).isSubset(of:Set(LessonCatalog.lessons.map(\.id)))) }
}
