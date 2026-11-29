import Foundation

struct CurriculumChapter: Identifiable {
    let category: LessonCategory
    let lessons: [Lesson]
    var id: String { category.rawValue }
    var minutes: Int { lessons.reduce(0) { $0 + $1.durationMinutes } }
    func completed(_ ids: Set<String>) -> Int { lessons.filter { ids.contains($0.id) }.count }
}
enum Curriculum {
    static func chapters(_ lessons: [Lesson]) -> [CurriculumChapter] {
        LessonCategory.allCases.compactMap { category in
            let members = lessons.filter { $0.category == category }.sorted { ($0.difficulty, $0.id) < ($1.difficulty, $1.id) }
            return members.isEmpty ? nil : CurriculumChapter(category: category, lessons: members)
        }
    }
    static func milestones(_ lessons: [Lesson], completed: Set<String>) -> [Int] {
        let count = Set(lessons.map(\.id)).intersection(completed).count
        return [1,5,10,20,50].filter { $0 <= count }
    }
}
