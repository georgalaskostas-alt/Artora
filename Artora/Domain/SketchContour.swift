import Foundation

enum SketchContour {
    // Exterior-connected background; enclosed interior marks are excluded.
    static func exterior(_ mask: SketchMask) -> SketchMask? {
        let n = mask.side
        guard n >= 3, mask.count >= 20 else { return nil }
        var seen = Array(repeating: false, count: n*n)
        var queue: [Int] = []
        func enqueue(_ i: Int) {
            if !seen[i] && !mask.ink[i] { seen[i] = true; queue.append(i) }
        }
        for i in 0..<n {
            enqueue(i); enqueue((n-1)*n+i); enqueue(i*n); enqueue(i*n+n-1)
        }
        func neighbors(_ i: Int) -> [Int] {
            var a: [Int] = []
            if i%n > 0 { a.append(i-1) }
            if i%n < n-1 { a.append(i+1) }
            if i/n > 0 { a.append(i-n) }
            if i/n < n-1 { a.append(i+n) }
            return a
        }
        var head = 0
        while head < queue.count {
            for j in neighbors(queue[head]) { enqueue(j) }
            head += 1
        }
        let enclosed = mask.ink.indices.filter { !mask.ink[$0] && !seen[$0] }.count
        guard enclosed >= max(20,n*n/50) else { return nil }
        let pixels: [UInt8] = mask.ink.indices.map { i in
            mask.ink[i] && neighbors(i).contains(where: { seen[$0] }) ? 0 : 255
        }
        guard let result = SketchMask(pixels: pixels, side: n), result.count >= 20 else { return nil }
        return result
    }
    static func compare(reference: SketchMask, drawing: SketchMask) -> SketchComparison? {
        guard let a = exterior(reference), let b = exterior(drawing) else { return nil }
        return SketchComparison.compare(reference: a, drawing: b)
    }
}
