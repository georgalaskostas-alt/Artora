import SwiftUI

enum PressureStrokeRenderer {
    static func draw(_ strokes: [DrawingStroke], progress: Double, in context: GraphicsContext) {
        let fractions = DrawingTimeline.fractions(strokes: strokes, progress: progress)
        for (stroke, fraction) in zip(strokes, fractions) {
            let points = stroke.visibleSamples(at: fraction)
            for (a,b) in zip(points, points.dropFirst()) {
                let pressure = (a.pressure + b.pressure) / 2
                let path = Path { p in
                    p.move(to: CGPoint(x: CGFloat(a.x), y: CGFloat(a.y)))
                    p.addLine(to: CGPoint(x: CGFloat(b.x), y: CGFloat(b.y)))
                }
                context.stroke(path, with: .color(Color.black.opacity(stroke.opacity * (0.15 + 0.85 * pressure))),
                    style: StrokeStyle(lineWidth: CGFloat(stroke.width * (0.25 + 0.75 * pressure)), lineCap: .round, lineJoin: .round))
            }
        }
    }
}
