import XCTest
@testable import Artora
final class SketchQualityTests: XCTestCase {
    func testBlankAndDense() throws {
        XCTAssertEqual(SketchQuality.assess(try XCTUnwrap(SketchMask(pixels:Array(repeating:255,count:4096),side:64))),.sparse)
        XCTAssertEqual(SketchQuality.assess(try XCTUnwrap(SketchMask(pixels:Array(repeating:0,count:4096),side:64))),.dense)
    }
    func testSmallClusterAndLine() throws {
        var p = [UInt8](repeating:255,count:4096)
        for y in 20..<24 { for x in 20..<24 { p[y*64+x] = 0 } }
        XCTAssertEqual(SketchQuality.assess(try XCTUnwrap(SketchMask(pixels:p,side:64))),.narrow)
        for y in 10..<50 { p[y*64+20] = 0 }
        XCTAssertEqual(SketchQuality.assess(try XCTUnwrap(SketchMask(pixels:p,side:64))),.usable)
    }
}
