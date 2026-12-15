import XCTest
@testable import Artora

final class DrawingStrokeTests: XCTestCase {
    private func stroke(_ duration: Double = 2) -> DrawingStroke {
        DrawingStroke(samples: [.init(x: 0,y: 0,pressure: 0), .init(x: 100,y: 100,pressure: 1)], width: 2, opacity: 0.8, duration: duration)
    }
    func testInterpolatedPressure() {
        let points = stroke().visibleSamples(at: 0.5)
        XCTAssertEqual(points.last, DrawingSample(x: 50,y: 50,pressure: 0.5))
    }
    func testSequentialTiming() {
        XCTAssertEqual(DrawingTimeline.fractions(strokes: [stroke(1),stroke(3)], progress: 0.625), [1,0.5])
    }
    func testInvalidDuration() {
        XCTAssertFalse(stroke(0).isValid)
        XCTAssertTrue(DrawingTimeline.fractions(strokes: [stroke(0)], progress: 1).isEmpty)
    }
    func testEndpoints() {
        XCTAssertTrue(stroke().visibleSamples(at: 0).isEmpty)
        XCTAssertEqual(stroke().visibleSamples(at: 1), stroke().samples)
    }
}
