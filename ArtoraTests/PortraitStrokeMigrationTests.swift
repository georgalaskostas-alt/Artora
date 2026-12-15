import XCTest
import SwiftUI
@testable import Artora

final class PortraitStrokeMigrationTests: XCTestCase {
    func testPortraitStagesConvert() {
        XCTAssertEqual(PortraitIllustrations.ids.count, 8)
        for id in PortraitIllustrations.ids {
            let paths = SketchIllustration.paths(for: id)
            XCTAssertEqual(paths.count, 6, id)
            for (index, path) in paths.enumerated() where index > 0 {
                let role = IllustrationStroke.role(lessonID: id, step: index)
                let strokes = PathStrokeAdapter.strokes(from: path, width: Double(role.width), opacity: 0.85 * role.opacity)
                XCTAssertFalse(strokes.isEmpty, "\(id) stage \(index)")
                XCTAssertTrue(strokes.allSatisfy { $0.isValid })
            }
        }
    }

    func testPortraitRoles() {
        XCTAssertEqual(IllustrationStroke.role(lessonID: "portrait", step: 0), .construction)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "portrait", step: 2), .detail)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "eye-study", step: 2), .outline)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "eye-study", step: 3), .detail)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "hand", step: 5), .hatching)
    }
}
