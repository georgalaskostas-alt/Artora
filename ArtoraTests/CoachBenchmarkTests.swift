import XCTest
@testable import Artora

final class CoachBenchmarkTests: XCTestCase {
    private let side = 128
    private func fixture(_ variant: Int) throws -> SketchMask {
        var p = [UInt8](repeating:255,count:side*side)
        func rect(_ x:Int,_ y:Int,_ w:Int,_ h:Int) {
            for yy in y..<(y+h) { for xx in x..<(x+w) { p[yy*side+xx] = 0 } }
        }
        rect(30,25,4,70)
        if variant != 1 { rect(30,91,55,4) }
        if variant == 2 { rect(75,30,4,50) }
        return try XCTUnwrap(SketchMask(pixels:p,side:side))
    }
    func testRotationBenchmark() throws {
        let reference = try fixture(0)
        for angle in [-15,-10,-5,0,5,10,15] {
            let drawing = try XCTUnwrap(SketchRegistration.rotate(reference,degrees:angle))
            let baseline = try XCTUnwrap(SketchRegistration.match(reference:reference,drawing:drawing,correctRotation:false))
            let trial = try XCTUnwrap(SketchRegistration.match(reference:reference,drawing:drawing,correctRotation:true))
            let b = min(baseline.comparison.referenceCoverage,baseline.comparison.drawingCoverage)
            let t = min(trial.comparison.referenceCoverage,trial.comparison.drawingCoverage)
            print("BENCH rotation=\(angle) baseline=\(b) trial=\(t) correction=\(trial.degrees)")
            XCTAssertGreaterThanOrEqual(t,b)
        }
    }
    func testIncompleteAndExtraBenchmark() throws {
        let reference = try fixture(0)
        for variant in [0,1,2] {
            let drawing = try fixture(variant)
            let match = try XCTUnwrap(SketchRegistration.match(reference:reference,drawing:drawing,correctRotation:false))
            let advice = SketchCoach.advice(for:match.comparison)
            print("BENCH variant=\(variant) reference=\(match.comparison.referenceCoverage) drawing=\(match.comparison.drawingCoverage) advice=\(advice)")
            if variant == 0 { XCTAssertEqual(advice,[.practice]) }
            else { XCTAssertNotEqual(advice,[.practice]) }
        }
    }
    func testLightingBenchmark() throws {
        let reference = try fixture(0)
        for contrast in [25,45,80] {
            let pixels = reference.ink.enumerated().map { i, ink -> UInt8 in
                let background = 140 + (i % side)*100/side
                return UInt8(background - (ink ? contrast : 0))
            }
            let mask = try XCTUnwrap(SketchLighting.mask(pixels,side:side))
            let matched = zip(reference.ink,mask.ink).filter { $0.0 && $0.1 }.count
            let falseInk = zip(reference.ink,mask.ink).filter { !$0.0 && $0.1 }.count
            print("BENCH contrast=\(contrast) recall=\(Double(matched)/Double(reference.count)) falseInk=\(falseInk)")
            XCTAssertLessThan(falseInk,side*side/10)
        }
    }
}
