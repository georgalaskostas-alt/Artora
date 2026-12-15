import Foundation

struct PersonalLesson: Codable, Identifiable {
    let id: UUID
    let created: Date
    let title: String
    let stages: [Data]
    var step: Int
    var completed: Bool
    var valid: Bool { stages.count == 4 && stages.allSatisfy { !$0.isEmpty && $0.count <= 2_000_000 } && stages.indices.contains(step) }
}

struct PersonalLessonStore {
    let directory: URL
    init(directory: URL = URL.documentsDirectory.appendingPathComponent("PersonalLessons", isDirectory: true)) { self.directory = directory }
    func save(_ lesson: PersonalLesson) throws {
        guard lesson.valid else { throw CocoaError(.fileWriteUnknown) }
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        try JSONEncoder().encode(lesson).write(to: url(lesson.id), options: [.atomic, .completeFileProtection])
    }
    func load() throws -> [PersonalLesson] {
        guard FileManager.default.fileExists(atPath: directory.path) else { return [] }
        return try FileManager.default.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil)
            .filter { $0.pathExtension == "lesson" }
            .map { try JSONDecoder().decode(PersonalLesson.self, from: Data(contentsOf: $0)) }
            .filter { $0.valid }.sorted { $0.created > $1.created }
    }
    func remove(_ id: UUID) throws { try FileManager.default.removeItem(at: url(id)) }
    private func url(_ id: UUID) -> URL { directory.appendingPathComponent(id.uuidString).appendingPathExtension("lesson") }
}
