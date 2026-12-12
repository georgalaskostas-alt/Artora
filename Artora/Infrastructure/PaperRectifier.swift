import CoreImage
import CoreGraphics

enum PaperRectifier {
    static func rectify(_ input: CIImage, corners: PaperCorners, context: CIContext) -> CGImage? {
        let extent = input.extent
        guard extent.width > 0, extent.height > 0, extent.width.isFinite, extent.height.isFinite else { return nil }
        let p = corners.points.map { CIVector(x: extent.minX + $0.x * extent.width, y: extent.minY + (1-$0.y)*extent.height) }
        let corrected = input.applyingFilter("CIPerspectiveCorrection", parameters: [
            "inputTopLeft":p[0], "inputTopRight":p[1], "inputBottomRight":p[2], "inputBottomLeft":p[3]
        ])
        let e = corrected.extent
        guard e.width.isFinite, e.height.isFinite, e.width >= 32, e.height >= 32 else { return nil }
        let scale = min(1, 768 / max(e.width,e.height))
        let image = corrected.transformed(by: CGAffineTransform(scaleX:scale,y:scale))
        return context.createCGImage(image,from:image.extent)
    }
}
