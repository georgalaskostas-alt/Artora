import Foundation
enum SketchQuality: Equatable {
    case usable, sparse, dense, narrow
    static func assess(_ mask: SketchMask) -> Self {
        let n = mask.side
        let count = mask.count
        if count <= 12 { return .sparse }
        if count >= n*n/2 { return .dense }
        let indices = mask.ink.indices.filter { mask.ink[$0] }
        let xs = indices.map { $0 % n }, ys = indices.map { $0 / n }
        guard let x0 = xs.min(), let x1 = xs.max(), let y0 = ys.min(), let y1 = ys.max() else { return .sparse }
        if max(x1-x0,y1-y0) < n/8 { return .narrow }
        return .usable
    }
}
