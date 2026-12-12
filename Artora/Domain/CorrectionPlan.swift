import Foundation

enum CorrectionPlan {
    enum Exercise: String, Equatable {
        case retake, proportions, outline, cleanup, balance, details, recall
        func text(greek: Bool) -> String {
            switch self {
            case .retake: return greek ? "Φωτογράφισε ξανά κάθετα, με ομοιόμορφο φωτισμό." : "Retake an overhead photo in even light."
            case .proportions: return greek ? "2 λεπτά: σχεδίασε ένα βοηθητικό ορθογώνιο με τις αναλογίες του προτύπου." : "2 minutes: draw a construction box matching the reference proportions."
            case .outline: return greek ? "3 λεπτά: εξασκήσου στο βασικό περίγραμμα χωρίς λεπτομέρειες." : "3 minutes: practice the main outline without details."
            case .cleanup: return greek ? "2 λεπτά: σύγκρινε τις πρόσθετες γραμμές και σβήσε μόνο τις περιττές βοηθητικές." : "2 minutes: compare extra lines and erase only unnecessary guides."
            case .balance: return greek ? "2 λεπτά: σύγκρινε τις δύο πλευρές με το πρότυπο, χωρίς να επιβάλλεις συμμετρία." : "2 minutes: compare both sides with the reference without forcing symmetry."
            case .details: return greek ? "3 λεπτά: διάλεξε μία περιοχή και σύγκρινε τις αποστάσεις και τις καμπύλες." : "3 minutes: choose one region and compare distances and curves."
            case .recall: return greek ? "5 λεπτά: επανάλαβε το σχέδιο από μνήμης και μετά σύγκρινέ το." : "5 minutes: redraw from memory, then compare."
            }
        }
    }
    static func exercises(result: SketchComparison, tips: [SketchProportions.Tip], contour: SketchComparison? = nil) -> [Exercise] {
        let advice = SketchCoach.advice(for: result)
        if advice == [.retake] { return [.retake] }
        var plan: [Exercise] = []
        if tips.contains(.wider) || tips.contains(.narrower) { plan.append(.proportions) }
        if let contour {
            if min(contour.referenceCoverage, contour.drawingCoverage) < 0.75 { plan.append(.outline) }
        } else if advice.contains(.outline) { plan.append(.outline) }
        if advice.contains(.simplify) { plan.append(.cleanup) }
        if tips.contains(.balance) { plan.append(.balance) }
        if advice.contains(.compareDetails) { plan.append(.details) }
        if plan.isEmpty { plan.append(.recall) }
        return Array(plan.prefix(3))
    }
}
