import Foundation

enum SketchRegistration {
    struct Match {
        let comparison: SketchComparison
        let degrees: Int
        var contour: SketchComparison? = nil
    }
    static func rotate(_ mask: SketchMask, degrees: Int) -> SketchMask? {
        let n = mask.side
        let a = Double(degrees) * .pi / 180
        let c = cos(a), s = sin(a), center = Double(n-1)/2
        var pixels = [UInt8](repeating:255,count:n*n)
        for y in 0..<n {
            for x in 0..<n {
                let dx = Double(x)-center, dy = Double(y)-center
                let sx = Int((c*dx+s*dy+center).rounded())
                let sy = Int((-s*dx+c*dy+center).rounded())
                if sx >= 0, sx < n, sy >= 0, sy < n, mask.ink[sy*n+sx] { pixels[y*n+x] = 0 }
            }
        }
        return SketchMask(pixels:pixels,side:n)
    }
    static func match(reference: SketchMask, drawing: SketchMask, correctRotation: Bool) -> Match? {
        guard reference.side == drawing.side, let a = SketchAlignment.normalize(reference), let b = SketchAlignment.normalize(drawing),
              let initial = SketchComparison.compare(reference:a,drawing:b) else { return nil }
        var best = Match(comparison:initial,degrees:0,contour:SketchContour.compare(reference:a,drawing:b))
        func score(_ r: SketchComparison) -> Double { min(r.referenceCoverage,r.drawingCoverage) }
        if correctRotation {
            for angle in [-5,5,-10,10,-15,15] {
                guard let rotated = rotate(b,degrees:angle), let normalized = SketchAlignment.normalize(rotated),
                      let candidate = SketchComparison.compare(reference:a,drawing:normalized) else { continue }
                if score(candidate) > score(best.comparison)+0.02 { best = Match(comparison:candidate,degrees:angle,contour:SketchContour.compare(reference:a,drawing:normalized)) }
            }
        }
        return best
    }
}
