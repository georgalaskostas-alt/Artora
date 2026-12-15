import Foundation

enum LearnerPlan {
    static func ordered(_ lessons: [Lesson], completed: Set<String>, interest: LessonCategory?, level: Int) -> [Lesson] {
        lessons.filter { !completed.contains($0.id) }.sorted {
            let a = abs($0.difficulty - level), b = abs($1.difficulty - level)
            if a != b { return a < b }
            if ($0.category == interest) != ($1.category == interest) { return $0.category == interest }
            return $0.id < $1.id
        }
    }
}
