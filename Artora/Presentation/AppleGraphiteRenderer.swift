import SwiftUI

enum AppleGraphiteRenderer {
    static func draw(step: Int, reveal: CGFloat, grade: PencilGrade, in context: GraphicsContext) {
        let progress = Double(min(1, max(0, reveal)))
        guard progress.isFinite, progress > 0 else { return }
        if step == 4 {
            var clipped = context
            clipped.clip(to: FinalIllustrations.paths(for: "apple")[1])
            for row in 0..<72 {
                for col in 0..<80 {
                    let i = row * 80 + col
                    let x = 35.0 + Double(col) * 2.2
                    let y = 52.0 + Double(row) * 2.2
                    let tone = GraphiteTone.apple(x: x, y: y)
                    guard Double(row + 1) / 72 <= progress else { continue }
                    let grain = GraphiteTone.noise(i)
                    let alpha = tone * grade.density * (0.06 + 0.20 * grain)
                    let path = Path { p in
                        p.move(to: CGPoint(x: x, y: y))
                        p.addQuadCurve(to: CGPoint(x: x - 2.8, y: y + 5.2), control: CGPoint(x: x - 0.6, y: y + 3.1))
                    }
                    clipped.stroke(path, with: .color(.black.opacity(alpha)), style: StrokeStyle(lineWidth: 0.7 + CGFloat(grain) * 0.8, lineCap: .round))
                }
            }
        } else if step == 5 {
            for i in 0..<30 {
                let t = Double(i) / 30
                guard t < progress else { continue }
                let y = 199 + t * 19
                let half = 62 * sqrt(max(0, 1 - pow((t - 0.4) / 0.65, 2)))
                let path = Path { p in
                    p.move(to: CGPoint(x: 139 - half, y: y))
                    p.addQuadCurve(to: CGPoint(x: 139 + half, y: y + 1), control: CGPoint(x: 139, y: y + 2))
                }
                context.stroke(path, with: .color(.black.opacity(grade.density * (1-t) * 0.19)), style: StrokeStyle(lineWidth: 1.1, lineCap: .round))
            }
        }
    }
}
