import Foundation

enum LessonPlayback {
    static func advance(_ progress: Double, elapsed: Double, speed: Double) -> Double {
        guard progress.isFinite, elapsed.isFinite, speed.isFinite else { return 0 }
        return min(1, max(0, progress) + max(0, elapsed) * min(2, max(0.5, speed)) / 2.4)
    }
}
