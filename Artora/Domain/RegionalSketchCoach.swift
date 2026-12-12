import Foundation

enum RegionalSketchCoach {
    struct Region: Equatable {
        let row: Int
        let column: Int
        let count: Int
        let missing: Bool
        func label(greek: Bool) -> String {
            let vertical = greek ? ["πάνω", "μεσαία", "κάτω"] : ["upper", "middle", "lower"]
            let horizontal = greek ? ["αριστερά", "κέντρο", "δεξιά"] : ["left", "center", "right"]
            return vertical[row] + " — " + horizontal[column]
        }
    }
    static func focus(_ result: SketchComparison) -> [Region] {
        guard SketchCoach.advice(for: result) != [.retake],
              result.missing.count == result.extra.count else { return [] }
        let n = Int(Double(result.missing.count).squareRoot())
        guard n >= 3, n <= 512, n*n == result.missing.count else { return [] }
        var regions: [Region] = []
        for (mask, missing) in [(result.missing, true), (result.extra, false)] {
            var counts = Array(repeating: 0, count: 9)
            for i in mask.indices where mask[i] {
                counts[((i/n)*3/n)*3 + (i%n)*3/n] += 1
            }
            guard let index = counts.indices.max(by: { counts[$0] < counts[$1] }),
                  counts[index] >= max(5, n*n/500) else { continue }
            regions.append(Region(row: index/3, column: index%3, count: counts[index], missing: missing))
        }
        return regions
    }
}
