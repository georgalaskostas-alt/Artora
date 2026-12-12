import CoreGraphics

struct PaperCorners: Equatable {
    let points: [CGPoint]
    init?(_ points: [CGPoint]) {
        guard points.count == 4, points.allSatisfy({ $0.x.isFinite && $0.y.isFinite && (0...1).contains($0.x) && (0...1).contains($0.y) }) else { return nil }
        let crosses = (0..<4).map { i -> CGFloat in
            let a = points[i], b = points[(i+1)%4], c = points[(i+2)%4]
            return (b.x-a.x)*(c.y-b.y)-(b.y-a.y)*(c.x-b.x)
        }
        guard crosses.allSatisfy({ $0 > 0.001 }) || crosses.allSatisfy({ $0 < -0.001 }) else { return nil }
        self.points = points
    }
    func smoothed(from previous: PaperCorners?) -> PaperCorners {
        guard let previous else { return self }
        let distance = zip(points,previous.points).map { hypot($0.0.x-$0.1.x,$0.0.y-$0.1.y) }.max() ?? 0
        guard distance < 0.12 else { return self }
        return PaperCorners(zip(points,previous.points).map { CGPoint(x:0.4*$0.0.x+0.6*$0.1.x,y:0.4*$0.0.y+0.6*$0.1.y) }) ?? self
    }
}
