import SwiftUI

enum GraphiteRenderer {
    struct Grain: Equatable {
        let x: CGFloat
        let y: CGFloat
        let opacity: Double
    }

    static func grain(seed: UInt64 = 42, count: Int = 700) -> [Grain] {
        var state = seed
        func sample() -> Double {
            state = state &* 6364136223846793005 &+ 1442695040888963407
            return Double(state >> 40) / 16777216
        }
        return (0..<max(0, min(count, 2000))).map { _ in
            Grain(x: CGFloat(sample() * 240), y: CGFloat(sample() * 240),
                  opacity: 0.015 + sample() * 0.035)
        }
    }

    private static let paperGrain = grain()

    static func paper(in context: GraphicsContext) {
        for dot in paperGrain {
            context.fill(Path(ellipseIn: CGRect(x: dot.x, y: dot.y, width: 0.65, height: 0.65)),
                         with: .color(.black.opacity(dot.opacity)))
        }
    }

    static func stroke(_ path: Path, role: IllustrationStroke, active: Bool,
                       in context: GraphicsContext) {
        let color = active ? ArtoraTheme.accent : Color(red: 0.20, green: 0.19, blue: 0.18)
        if role == .construction {
            context.stroke(path, with: .color(color.opacity(role.opacity)), style: role.style)
            return
        }
        let width = role.width
        context.stroke(path, with: .color(color.opacity(0.10 * role.opacity)),
                       style: StrokeStyle(lineWidth: width * 1.8, lineCap: .round, lineJoin: .round))
        var offset = context
        offset.translateBy(x: 0.22, y: -0.18)
        offset.stroke(path, with: .color(color.opacity(0.24 * role.opacity)),
                      style: StrokeStyle(lineWidth: width * 1.15, lineCap: .round, lineJoin: .round))
        context.stroke(path, with: .color(color.opacity(0.78 * role.opacity)),
                       style: StrokeStyle(lineWidth: width * 0.78, lineCap: .round, lineJoin: .round))
    }
}
