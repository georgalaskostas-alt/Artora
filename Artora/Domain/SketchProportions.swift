import Foundation

enum SketchProportions {
    enum Tip: String, Equatable {
        case wider, narrower, balance
        func text(greek: Bool) -> String {
            switch self {
            case .wider: return greek ? "Σύγκρινε το πλάτος με το ύψος: το σχέδιο φαίνεται στενότερο από το πρότυπο." : "Compare width and height: your sketch appears narrower than the reference."
            case .narrower: return greek ? "Σύγκρινε το πλάτος με το ύψος: το σχέδιο φαίνεται πλατύτερο από το πρότυπο." : "Compare width and height: your sketch appears wider than the reference."
            case .balance: return greek ? "Έλεγξε την κατανομή των γραμμών δεξιά και αριστερά σε σχέση με το πρότυπο." : "Compare the distribution of lines on the left and right with the reference."
            }
        }
    }
    private static func metrics(_ mask: SketchMask) -> (ratio: Double, balance: Double)? {
        let n = mask.side
        let points = mask.ink.indices.filter { mask.ink[$0] }
        guard points.count >= 20, let minX = points.map({ $0 % n }).min(), let maxX = points.map({ $0 % n }).max(),
              let minY = points.map({ $0 / n }).min(), let maxY = points.map({ $0 / n }).max(),
              maxX-minX >= 8, maxY-minY >= 8 else { return nil }
        let center = Double(minX+maxX)/2
        let left = points.reduce(0.0) { $0 + (Double($1 % n) < center ? 1 : Double($1 % n) == center ? 0.5 : 0) }
        return (Double(maxX-minX+1)/Double(maxY-minY+1), left/Double(points.count))
    }
    static func tips(reference: SketchMask, drawing: SketchMask, comparison: SketchComparison) -> [Tip] {
        guard SketchCoach.advice(for: comparison) != [.retake],
              let a = metrics(reference), let b = metrics(drawing) else { return [] }
        var result: [Tip] = []
        if b.ratio/a.ratio < 0.8 { result.append(.wider) }
        else if b.ratio/a.ratio > 1.25 { result.append(.narrower) }
        if abs(a.balance-b.balance) > 0.18 { result.append(.balance) }
        return result
    }
}
