import SwiftUI

enum PreparedDrawingCatalog {
    struct Stage {
        let path: Path
        let role: IllustrationStroke
        let strokes: [DrawingStroke]
    }

    static let ids = NatureIllustrations.ids
        .union(["apple", "flower", "mushroom"])
        .union(AnimalIllustrations.ids)
        .union(ObjectIllustrations.ids)
        .union(FundamentalIllustrations.ids)
        .union(PortraitIllustrations.ids)
        .union(ArchitectureIllustrations.ids)
        .union(LandscapeIllustrations.ids)

    private static let catalog: [String: [Stage]] = Dictionary(uniqueKeysWithValues:
        ids.map { id in
            (id, SketchIllustration.paths(for: id).enumerated().map { index, path in
                let role = IllustrationStroke.role(lessonID: id, step: index)
                let strokes: [DrawingStroke]
                if role == .construction {
                    strokes = []
                } else if id == "apple" && (1...3).contains(index) {
                    strokes = AppleStrokeLesson.strokes(step: index)
                } else if id == "apple" {
                    strokes = []
                } else {
                    strokes = PathStrokeAdapter.strokes(from: path, width: Double(role.width), opacity: 0.85 * role.opacity)
                }
                return Stage(path: path, role: role, strokes: strokes)
            })
        }
    )

    static func stages(for id: String) -> [Stage] {
        catalog[id] ?? SketchIllustration.paths(for: id).enumerated().map { index, path in
            Stage(path: path, role: IllustrationStroke.role(lessonID: id, step: index), strokes: [])
        }
    }
}
