import XCTest
@testable import Artora

final class PaperCornersTests: XCTestCase {
    private func corners(_ dx: CGFloat = 0) -> PaperCorners {
        PaperCorners([CGPoint(x:0.2+dx,y:0.2),CGPoint(x:0.8+dx,y:0.2),CGPoint(x:0.8+dx,y:0.8),CGPoint(x:0.2+dx,y:0.8)])!
    }
    func testSmoothSmallMovement() {
        XCTAssertEqual(corners(0.05).smoothed(from: corners()).points[0].x,0.22,accuracy:0.0001)
    }
    func testResetLargeMovement() {
        XCTAssertEqual(corners(0.15).smoothed(from: corners()),corners(0.15))
    }
    func testRejectDegenerate() {
        XCTAssertNil(PaperCorners(Array(repeating: .zero,count:4)))
    }
}
