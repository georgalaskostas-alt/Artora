import XCTest
@testable import Artora

final class IllustrationStrokeTests: XCTestCase {
    func testKnownRoles() {
        XCTAssertEqual(IllustrationStroke.role(lessonID: "portrait", step: 0), .construction)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "sphere-shading", step: 2), .construction)
        XCTAssertEqual(IllustrationStroke.role(lessonID: "sphere-shading", step: 3), .hatching)
    }
    func testDefaultAndWidths() {
        XCTAssertEqual(IllustrationStroke.role(lessonID: "apple", step: 0), .construction)
        XCTAssertLessThan(IllustrationStroke.construction.width, IllustrationStroke.outline.width)
        XCTAssertLessThan(IllustrationStroke.construction.opacity, 1)
    }
}
