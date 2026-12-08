import Foundation

enum AppleStrokeLesson {
    private static func curve(_ a: (Double, Double), _ b: (Double, Double), _ c: (Double, Double), _ d: (Double, Double), duration: Double = 1, width: Double = 1.8) -> DrawingStroke {
        let samples = (0...32).map { i -> DrawingSample in
            let t = Double(i) / 32
            let u = 1 - t
            let x = u*u*u*a.0 + 3*u*u*t*b.0 + 3*u*t*t*c.0 + t*t*t*d.0
            let y = u*u*u*a.1 + 3*u*u*t*b.1 + 3*u*t*t*c.1 + t*t*t*d.1
            return DrawingSample(x: x, y: y, pressure: 0.35 + 0.5 * sin(Double.pi * t))
        }
        return DrawingStroke(samples: samples, width: width, opacity: 0.85, duration: duration)
    }

    static func strokes(step: Int) -> [DrawingStroke] {
        switch step {
        case 1:
            return [
                curve((120,68),(83,39),(48,57),(43,101)),
                curve((43,101),(37,143),(63,187),(88,196)),
                curve((88,196),(99,202),(110,201),(120,194),duration: 0.5),
                curve((120,194),(133,203),(146,203),(159,194),duration: 0.5),
                curve((159,194),(191,174),(207,132),(198,96)),
                curve((198,96),(189,54),(151,47),(120,68))
            ]
        case 2:
            return [
                curve((117,67),(112,51),(115,37),(125,23)),
                curve((125,23),(128,24),(130,25),(132,26),duration: 0.25),
                curve((132,26),(125,40),(122,52),(124,66)),
                curve((96,65),(112,75),(128,75),(145,65),width: 1.3)
            ]
        case 3:
            return [
                curve((128,39),(148,19),(168,15),(188,23)),
                curve((188,23),(175,46),(151,52),(128,39)),
                curve((130,39),(146,34),(162,30),(178,25),width: 1.1),
                curve((146,34),(148,30),(151,26),(153,23),duration: 0.4,width: 0.9),
                curve((155,32),(159,34),(163,37),(167,40),duration: 0.4,width: 0.9)
            ]
        default: return []
        }
    }
}
