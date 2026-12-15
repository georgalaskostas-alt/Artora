import Foundation

enum GraphiteTone {
    static func apple(x: Double, y: Double) -> Double {
        guard x.isFinite, y.isFinite else { return 0 }
        let distance = hypot((x - 86) / 115, (y - 91) / 125)
        let core = min(1, max(0, (distance - 0.22) / 0.85))
        let reflected = 1 - 0.30 * max(0, min(1, (x - 174) / 30))
        return core * reflected
    }
    static func noise(_ index: Int) -> Double {
        let n = UInt64(truncatingIfNeeded: index) &* 6364136223846793005 &+ 1442695040888963407
        return Double((n ^ (n >> 21)) & 65535) / 65535
    }
}
