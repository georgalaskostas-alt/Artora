import XCTest
@testable import Artora
final class SketchRegistrationTests: XCTestCase {
    func testIdentity() throws {
        var p = [UInt8](repeating:255,count:64*64)
        for y in 15..<45 { p[y*64+20] = 0 }
        for x in 20..<45 { p[44*64+x] = 0 }
        let m = try XCTUnwrap(SketchMask(pixels:p,side:64))
        let result = try XCTUnwrap(SketchRegistration.match(reference:m,drawing:m,correctRotation:true))
        XCTAssertEqual(result.degrees,0)
        XCTAssertEqual(result.comparison.referenceCoverage,1)
    }
    func testUniformLighting() throws {
        let m = try XCTUnwrap(SketchLighting.mask([UInt8](repeating:130,count:64*64),side:64))
        XCTAssertEqual(m.count,0)
    }
    func testDarkStrokeOnGray() throws {
        var p = [UInt8](repeating:150,count:64*64)
        for y in 15..<45 { p[y*64+20] = 60 }
        let m = try XCTUnwrap(SketchLighting.mask(p,side:64))
        XCTAssertEqual(m.count,30)
    }
    func testRotationPreservesCentralPixel() throws {
        var p = [UInt8](repeating:255,count:65*65); p[32*65+32] = 0
        let m = try XCTUnwrap(SketchMask(pixels:p,side:65))
        XCTAssertTrue(try XCTUnwrap(SketchRegistration.rotate(m,degrees:15)).ink[32*65+32])
    }
}
