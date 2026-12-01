import Foundation

struct Lesson: Identifiable, Hashable {
    let id: String
    let titleEN: String
    let titleEL: String
    let category: LessonCategory
    let difficulty: Int
    let durationMinutes: Int
    let systemImage: String
    let steps: [LessonStep]

    func title(for language: LearningLanguage) -> String {
        language == .greek ? titleEL : titleEN
    }
}

struct LessonStep: Identifiable, Hashable {
    let id: String
    let instructionEN: String
    let instructionEL: String

    func instruction(for language: LearningLanguage) -> String {
        language == .greek ? instructionEL : instructionEN
    }
}

enum LessonCategory: String, CaseIterable, Identifiable {
    case foundations, nature, animals, objects, portraits, architecture, landscapes

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .foundations: return "square.on.circle"
        case .nature: return "leaf"
        case .animals: return "pawprint"
        case .objects: return "cube"
        case .portraits: return "person.crop.circle"
        case .architecture: return "building.2"
        case .landscapes: return "mountain.2"
        }
    }

    func name(for language: LearningLanguage) -> String {
        switch (self, language) {
        case (.foundations, .greek): return "Βασικές τεχνικές"
        case (.foundations, .english): return "Foundations"
        case (.nature, .greek): return "Φύση"
        case (.nature, .english): return "Nature"
        case (.animals, .greek): return "Ζώα"
        case (.animals, .english): return "Animals"
        case (.objects, .greek): return "Αντικείμενα"
        case (.objects, .english): return "Objects"
        case (.portraits, .greek): return "Πορτρέτα"
        case (.portraits, .english): return "Portraits"
        case (.architecture, .greek): return "Αρχιτεκτονική"
        case (.architecture, .english): return "Architecture"
        case (.landscapes, .greek): return "Τοπία"
        case (.landscapes, .english): return "Landscapes"
        }
    }
}

enum LearningLanguage: String, CaseIterable, Identifiable {
    case greek = "el"
    case english = "en"
    var id: String { rawValue }
    var label: String { self == .greek ? "Ελληνικά" : "English" }
}

enum LessonCatalog {
    static let lessons: [Lesson] = [
        Lesson(id: "basic-shapes", titleEN: "Shape your first sketch", titleEL: "Τα πρώτα σου σχήματα", category: .foundations, difficulty: 1, durationMinutes: 20, systemImage: "circle.grid.2x2",
            steps: [LessonStep(id: "shapes-1", instructionEN: "Mark three centers.", instructionEL: "Σημείωσε τρία κέντρα."),LessonStep(id: "shapes-2", instructionEN: "Draw a circle.", instructionEL: "Σχεδίασε κύκλο."),LessonStep(id: "shapes-3", instructionEN: "Draw a square.", instructionEL: "Σχεδίασε τετράγωνο."),LessonStep(id: "shapes-4", instructionEN: "Draw a triangle.", instructionEL: "Σχεδίασε τρίγωνο."),LessonStep(id: "shapes-5", instructionEN: "Add an ellipse below.", instructionEL: "Πρόσθεσε έλλειψη κάτω."),LessonStep(id: "shapes-6", instructionEN: "Practice parallel strokes below the shapes.", instructionEL: "Εξασκήσου σε παράλληλες γραμμές κάτω από τα σχήματα.")]),
        Lesson(id: "simple-leaf", titleEN: "Leaf study", titleEL: "Μελέτη φύλλου", category: .nature, difficulty: 1, durationMinutes: 18, systemImage: "leaf", steps: [LessonStep(id: "leaf-1", instructionEN: "Mark the tip, base and width.", instructionEL: "Σημείωσε κορυφή, βάση και πλάτος."),LessonStep(id: "leaf-2", instructionEN: "Draw the curved midrib and stem.", instructionEL: "Σχεδίασε την κεντρική νεύρωση και τον μίσχο."),LessonStep(id: "leaf-3", instructionEN: "Shape both curved edges.", instructionEL: "Διαμόρφωσε τις δύο καμπύλες πλευρές."),LessonStep(id: "leaf-4", instructionEN: "Add branching veins.", instructionEL: "Πρόσθεσε διακλαδώσεις νευρώσεων."),LessonStep(id: "leaf-5", instructionEN: "Add fine secondary veins.", instructionEL: "Πρόσθεσε λεπτές δευτερεύουσες νευρώσεις."),LessonStep(id: "leaf-6", instructionEN: "Hatch the lower right surface.", instructionEL: "Σκίασε με γραμμές την κάτω δεξιά επιφάνεια.")]),
        Lesson(id: "little-cat", titleEN: "Sketch a curious cat", titleEL: "Σχεδίασε μια περίεργη γάτα", category: .animals, difficulty: 2, durationMinutes: 20, systemImage: "cat",
            steps: [LessonStep(id: "cat-1", instructionEN: "Mark head proportions.", instructionEL: "Σημείωσε τις αναλογίες κεφαλιού."),LessonStep(id: "cat-2", instructionEN: "Shape cheeks and ears.", instructionEL: "Διαμόρφωσε μάγουλα και αυτιά."),LessonStep(id: "cat-3", instructionEN: "Draw eyes and nose.", instructionEL: "Σχεδίασε μάτια και μύτη."),LessonStep(id: "cat-4", instructionEN: "Add muzzle and whiskers.", instructionEL: "Πρόσθεσε μουσούδα και μουστάκια."),LessonStep(id: "cat-5", instructionEN: "Draw chest and fur tufts.", instructionEL: "Σχεδίασε στήθος και τούφες."),LessonStep(id: "cat-6", instructionEN: "Hatch ears and cheeks.", instructionEL: "Σκίασε αυτιά και μάγουλα.")]),
        Lesson(id: "coffee-cup", titleEN: "A cozy coffee cup", titleEL: "Μια κούπα καφέ", category: .objects, difficulty: 2, durationMinutes: 20, systemImage: "cup.and.saucer",
            steps: [LessonStep(id: "cup-1", instructionEN: "Mark axis and rim width.", instructionEL: "Σημείωσε άξονα και πλάτος χείλους."),LessonStep(id: "cup-2", instructionEN: "Draw rim ellipses.", instructionEL: "Σχεδίασε τις ελλείψεις του χείλους."),LessonStep(id: "cup-3", instructionEN: "Shape the curved body.", instructionEL: "Διαμόρφωσε το καμπύλο σώμα."),LessonStep(id: "cup-4", instructionEN: "Add the handle.", instructionEL: "Πρόσθεσε το χερούλι."),LessonStep(id: "cup-5", instructionEN: "Draw saucer and base.", instructionEL: "Σχεδίασε πιατάκι και βάση."),LessonStep(id: "cup-6", instructionEN: "Hatch the right side.", instructionEL: "Σκίασε τη δεξιά πλευρά.")])
    ] + ExtraLessons.lessons + ExpandedLessons.lessons + AdvancedLessons.lessons + SpecialtyLessons.lessons + ProjectLessons.lessons + FinalLessons.lessons
}
