import SwiftUI

enum PencilGrade: String, CaseIterable {
    case h2 = "2H", hb = "HB", b2 = "2B", b6 = "6B"
    var density: Double {
        switch self {
        case .h2: return 0.35
        case .hb: return 0.55
        case .b2: return 0.78
        case .b6: return 1
        }
    }
}

enum ShadingRenderer {
    static func supports(_ id: String) -> Bool {
        ["sphere-shading", "cylinder", "cone", "crosshatch", "apple"].contains(id)
    }

    static func hatch(in rect: CGRect, spacing: CGFloat, crossed: Bool) -> Path {
        guard spacing.isFinite, spacing >= 2, rect.width > 0, rect.height > 0,
              rect.width <= 240, rect.height <= 240 else { return Path() }
        return Path { p in
            for offset in stride(from: -rect.height, through: rect.width, by: spacing) {
                let lo = max(0, -offset)
                let hi = min(rect.height, rect.width - offset)
                guard hi > lo else { continue }
                p.move(to: CGPoint(x: rect.minX + offset + lo, y: rect.maxY - lo))
                p.addLine(to: CGPoint(x: rect.minX + offset + hi, y: rect.maxY - hi))
                if crossed {
                    p.move(to: CGPoint(x: rect.maxX - offset - lo, y: rect.maxY - lo))
                    p.addLine(to: CGPoint(x: rect.maxX - offset - hi, y: rect.maxY - hi))
                }
            }
        }
    }

    static func draw(lessonID: String, step: Int, reveal: CGFloat, grade: PencilGrade,
                     in context: GraphicsContext) {
        let amount = Double(min(1, max(0, reveal))) * grade.density
        guard amount > 0 else { return }
        let ink = Color.black
        switch (lessonID, step) {
        case ("apple", 4):
            let body = FinalIllustrations.paths(for: "apple")[1]
            context.fill(body, with: .radialGradient(
                Gradient(colors: [.clear, .clear, ink.opacity(0.55 * amount), ink.opacity(0.35 * amount)]),
                center: CGPoint(x: 83, y: 92), startRadius: 0, endRadius: 140))
        case ("apple", 5):
            let shadow = Path(ellipseIn: CGRect(x: 78, y: 198, width: 146, height: 24))
            context.fill(shadow, with: .radialGradient(
                Gradient(colors: [ink.opacity(0.45 * amount), .clear]),
                center: CGPoint(x: 135, y: 207), startRadius: 0, endRadius: 78))
        case ("sphere-shading", 4):
            let sphere = Path(ellipseIn: CGRect(x: 40, y: 40, width: 160, height: 160))
            context.fill(sphere, with: .radialGradient(
                Gradient(stops: [.init(color: .clear, location: 0),
                                 .init(color: .clear, location: 0.24),
                                 .init(color: ink.opacity(0.16 * amount), location: 0.52),
                                 .init(color: ink.opacity(0.65 * amount), location: 0.88),
                                 .init(color: ink.opacity(0.42 * amount), location: 1)]),
                center: CGPoint(x: 87, y: 80), startRadius: 0, endRadius: 142))
        case ("sphere-shading", 5):
            let shadow = Path(ellipseIn: CGRect(x: 115, y: 204, width: 105, height: 15))
            context.fill(shadow, with: .radialGradient(
                Gradient(colors: [ink.opacity(0.6 * amount), .clear]),
                center: CGPoint(x: 145, y: 211), startRadius: 0, endRadius: 75))
        case ("cylinder", 4):
            let body = Path { p in
                p.move(to: CGPoint(x: 60, y: 57))
                p.addQuadCurve(to: CGPoint(x: 180, y: 57), control: CGPoint(x: 120, y: 102))
                p.addLine(to: CGPoint(x: 180, y: 180))
                p.addQuadCurve(to: CGPoint(x: 60, y: 180), control: CGPoint(x: 120, y: 225))
                p.closeSubpath()
            }
            context.fill(body, with: .linearGradient(Gradient(colors: [.clear, .clear, ink.opacity(0.6 * amount), ink.opacity(0.25 * amount)]), startPoint: CGPoint(x: 60, y: 120), endPoint: CGPoint(x: 180, y: 120)))
        case ("cone", 4):
            let body = Path { p in
                p.addLines([CGPoint(x: 120, y: 25), CGPoint(x: 195, y: 190)])
                p.addQuadCurve(to: CGPoint(x: 45, y: 190), control: CGPoint(x: 120, y: 230))
                p.closeSubpath()
            }
            context.fill(body, with: .linearGradient(Gradient(colors: [.clear, .clear, ink.opacity(0.6 * amount)]), startPoint: CGPoint(x: 45, y: 120), endPoint: CGPoint(x: 195, y: 120)))
        case ("crosshatch", 2), ("crosshatch", 4):
            for i in 0..<3 where step == 2 || i > 0 {
                let rect = CGRect(x: 20 + i * 75, y: 95, width: 50, height: 50)
                let path = hatch(in: rect, spacing: CGFloat(12 - i * 3), crossed: step == 4)
                context.stroke(path, with: .color(ink.opacity(0.22 * amount)), lineWidth: 0.8)
            }
        default: break
        }
    }
}
