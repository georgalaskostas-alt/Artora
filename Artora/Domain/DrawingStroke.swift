import Foundation

struct DrawingSample: Codable, Equatable {
    let x: Double
    let y: Double
    let pressure: Double
}

struct DrawingStroke: Codable, Equatable {
    let samples: [DrawingSample]
    let width: Double
    let opacity: Double
    let duration: Double
    var isValid: Bool {
        samples.count >= 2 && samples.count <= 4096 &&
        width.isFinite && width > 0 && width <= 30 &&
        opacity.isFinite && (0...1).contains(opacity) &&
        duration.isFinite && duration > 0 && duration <= 60 &&
        samples.allSatisfy { $0.x.isFinite && $0.y.isFinite &&
            (0...240).contains($0.x) && (0...240).contains($0.y) &&
            $0.pressure.isFinite && (0...1).contains($0.pressure) }
    }
    func visibleSamples(at fraction: Double) -> [DrawingSample] {
        guard isValid, fraction.isFinite, fraction > 0 else { return [] }
        let position = min(1, fraction) * Double(samples.count - 1)
        let index = Int(position)
        var result = Array(samples.prefix(index + 1))
        if index < samples.count - 1 && position > Double(index) {
            let a = samples[index], b = samples[index + 1], t = position - Double(index)
            result.append(DrawingSample(x: a.x + (b.x-a.x)*t, y: a.y + (b.y-a.y)*t, pressure: a.pressure + (b.pressure-a.pressure)*t))
        }
        return result
    }
}

enum DrawingTimeline {
    static func fractions(strokes: [DrawingStroke], progress: Double) -> [Double] {
        guard progress.isFinite, strokes.allSatisfy({ $0.isValid }) else { return [] }
        let total = strokes.reduce(0) { $0 + $1.duration }
        var remaining = min(1, max(0, progress)) * total
        return strokes.map { stroke in
            let fraction = min(1, max(0, remaining / stroke.duration))
            remaining -= stroke.duration
            return fraction
        }
    }
}
