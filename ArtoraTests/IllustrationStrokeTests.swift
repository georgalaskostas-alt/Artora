import XCTest
@testable import Artora

final class IllustrationStrokeTests: XCTestCase {
    func testKnownRoles() {
        XCTAssertEqual(IllustrationStroke.role(lessonID: "portrait", step: 1), .construction)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "sphere-shading", step: 2), .hatching)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "sphere-shading", step: 3), .shadow)
    }
    func testDefaultAndWidths() {
        XCTAssertEqual(IllustrationStroke.role(lessonID: "apple", step: 0), .outline)
        XCTAssertLessThan(IllustrationStroke.construction.width, IllustrationStroke.outline.width)
        XCTAssertLessThan(IllustrationStroke.construction.opacity, 1)
    }
}
