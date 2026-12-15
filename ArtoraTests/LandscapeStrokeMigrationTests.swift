import XCTest
import SwiftUI
@testable import Artora

final class LandscapeStrokeMigrationTests: XCTestCase {
    func testLandscapeStagesConvert() {
        XCTAssertEqual(LandscapeIllustrations.ids.count, 6)
        for id in LandscapeIllustrations.ids {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            XCTAssertEqual(IllustrationStroke.role(lessonID: id, step: 0), .construction)
            for (index, path) in paths.enumerated() where index > 0 {
                let role = IllustrationStroke.role(lessonID: id, step: index)
                let strokes = PathStrokeAdapter.strokes(from: path, width: Double(role.width), opacity: 0.85 * role.opacity)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
            }
        }
    }

    func testCompleteMigrationCatalog() {
        let groups: [Set<String>] = [
            NatureIllustrations.ids.union(["apple", "flower", "mushroom"]),
            AnimalIllustrations.ids, ObjectIllustrations.ids,
            FundamentalIllustrations.ids, PortraitIllustrations.ids,
            ArchitectureIllustrations.ids, LandscapeIllustrations.ids
        ]
        let all = groups.flatMap { Array($0) }
        XCTAssertEqual(all.count, 50)
        XCTAssertEqual(Set(all).count, 50)
        XCTAssertEqual(all.reduce(0) { $0 + SketchIllustration.paths(for: $1).count }, 300)
    }
}
