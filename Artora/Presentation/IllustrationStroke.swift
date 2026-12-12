import SwiftUI

enum IllustrationStroke: Equatable {
    case outline, construction, detail, hatching, shadow
    static func role(lessonID: String, step: Int) -> Self {
        if FundamentalIllustrations.ids.contains(lessonID) {
            if FundamentalIllustrations.isGuide(lessonID, step) { return .construction }
            if lessonID == "crosshatch" && step >= 2 { return .hatching }
            if ["sphere-shading", "cylinder", "cone", "cube"].contains(lessonID) && step >= 4 { return .hatching }
            if lessonID == "sphere-shading" && step == 3 { return .hatching }
            return step == 5 ? .hatching : .outline
        }
        if PortraitIllustrations.ids.contains(lessonID) {
            switch step {
            case 0: return .construction
            case 5: return .hatching
            case 2, 3: return ["portrait", "nose", "ear"].contains(lessonID) || (lessonID == "eye-study" && step == 3) ? .detail : .outline
            case 4: return .detail
            default: return .outline
            }
        }
        if NatureIllustrations.ids.contains(lessonID) || AnimalIllustrations.ids.contains(lessonID) || ObjectIllustrations.ids.contains(lessonID) || ArchitectureIllustrations.ids.contains(lessonID) || LandscapeIllustrations.ids.contains(lessonID) {
            switch step { case 0: return .construction; case 4: return .detail; case 5: return .hatching; default: return .outline }
        }
        switch (lessonID, step) {
        case ("flower", 0), ("mushroom", 0), ("apple", 0), ("portrait", 1), ("lake", 0), ("sphere-shading", 1): return .construction
        case ("flower", 5), ("mushroom", 4), ("mushroom", 5), ("apple", 4), ("apple", 5), ("sphere-shading", 2), ("cylinder", 2): return .hatching
        case ("sphere-shading", 3): return .shadow
        case ("flower", 4), ("mushroom", 3), ("apple", 2), ("apple", 3), ("portrait", 2), ("portrait", 3), ("eye-study", 2), ("eye-study", 3), ("archway", 3), ("lake", 2), ("lake", 3): return .detail
        default: return .outline
        }
    }
    var width: CGFloat {
        switch self {
        case .outline: return 2.2
        case .construction: return 0.9
        case .detail: return 1.5
        case .hatching: return 1.1
        case .shadow: return 0.8
        }
    }
    var opacity: Double {
        switch self {
        case .construction: return 0.38
        case .hatching: return 0.65
        case .shadow: return 0.45
        default: return 1
        }
    }
    var style: StrokeStyle {
        StrokeStyle(lineWidth: width, lineCap: .round, lineJoin: .round,
                    dash: self == .construction ? [4, 3] : [])
    }
}
