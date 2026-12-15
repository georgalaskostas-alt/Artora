import SwiftUI

enum PathStrokeAdapter {
    static func strokes(from path: Path, width: Double = 1.8, opacity: Double = 0.85) -> [DrawingStroke] {
        var result: [DrawingStroke] = []
        var invalid = false
        var current = CGPoint.zero
        var start = CGPoint.zero
        func append(_ end: CGPoint, _ sample: (Double) -> CGPoint) {
            let points = (0...24).map { i -> DrawingSample in
                let t = Double(i)/24
                let p = sample(t)
                return DrawingSample(x: Double(p.x), y: Double(p.y), pressure: 0.35 + 0.5*sin(.pi*t))
            }
            let length = zip(points, points.dropFirst()).reduce(0.0) { total, pair in
                total + hypot(pair.1.x - pair.0.x, pair.1.y - pair.0.y)
            }
            let stroke = DrawingStroke(samples: points, width: width, opacity: opacity, duration: max(0.15, length/80))
            if stroke.isValid { result.append(stroke) } else { invalid = true }
            current = end
        }
        func mix(_ a: CGPoint, _ b: CGPoint, _ t: Double) -> CGPoint {
            CGPoint(x: a.x+(b.x-a.x)*CGFloat(t), y: a.y+(b.y-a.y)*CGFloat(t))
        }
        path.forEach { element in
            let a = current
            switch element {
            case .move(to: let p): current = p; start = p
            case .line(to: let p): append(p) { mix(a,p,$0) }
            case .quadCurve(to: let p, control: let c):
                append(p) { t in mix(mix(a,c,t),mix(c,p,t),t) }
            case .curve(to: let p, control1: let c, control2: let d):
                append(p) { t in mix(mix(mix(a,c,t),mix(c,d,t),t),mix(mix(c,d,t),mix(d,p,t),t),t) }
            case .closeSubpath: if current != start { let p = start; append(p) { mix(a,p,$0) } }
            }
        }
        return invalid ? [] : result
    }
}
