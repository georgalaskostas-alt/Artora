import XCTest
@testable import Artora

final class PersonalLessonStoreTests: XCTestCase {
    func testRoundTripAndProgress() throws {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: dir) }
        let store = PersonalLessonStore(directory: dir)
        var lesson = PersonalLesson(id: UUID(), created: Date(), title: "Test", stages: Array(repeating: Data([1]), count: 4), step: 0, completed: false)
        try store.save(lesson)
        lesson.step = 3; lesson.completed = true
        try store.save(lesson)
        XCTAssertEqual(try store.load().first?.step, 3)
        XCTAssertEqual(try store.load().first?.completed, true)
        try store.remove(lesson.id)
        XCTAssertTrue(try store.load().isEmpty)
    }
    func testInvalidRejected() {
        let lesson = PersonalLesson(id: UUID(), created: Date(), title: "Test", stages: [], step: 0, completed: false)
        XCTAssertFalse(lesson.valid)
    }
}
