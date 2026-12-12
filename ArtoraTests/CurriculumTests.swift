import XCTest
@testable import Artora
final class CurriculumTests: XCTestCase {
    func testPartition() {
        let chapters = Curriculum.chapters(LessonCatalog.lessons)
        XCTAssertEqual(chapters.flatMap(\.lessons).count, LessonCatalog.lessons.count)
        XCTAssertEqual(chapters.reduce(0) { $0 + $1.minutes }, LessonCatalog.lessons.reduce(0) { $0 + $1.durationMinutes })
    }
    func testMilestonesIgnoreUnknownIDs() {
        XCTAssertEqual(Curriculum.milestones(LessonCatalog.lessons, completed: ["unknown"]), [])
        XCTAssertEqual(Curriculum.milestones(LessonCatalog.lessons, completed: Set(LessonCatalog.lessons.prefix(5).map(\.id))), [1,5])
    }
    @MainActor func testFavoritesPersistence() {
        let name = "ArtoraFavorites-" + UUID().uuidString
        let defaults = UserDefaults(suiteName: name)!
        defer { defaults.removePersistentDomain(forName: name) }
        let lesson = LessonCatalog.lessons[0]
        let store = ProgressStore(defaults: defaults)
        store.toggleFavorite(lesson)
        XCTAssertTrue(ProgressStore(defaults: defaults).favoriteIDs.contains(lesson.id))
        store.toggleFavorite(lesson)
        XCTAssertFalse(ProgressStore(defaults: defaults).favoriteIDs.contains(lesson.id))
    }
}
