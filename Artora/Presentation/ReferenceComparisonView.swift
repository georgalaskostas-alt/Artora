import SwiftUI
import UIKit

struct ReferenceComparisonView: View {
    let image: UIImage
    let greek: Bool
    @State private var lessonID: String
    init(image: UIImage, greek: Bool, initialLessonID: String? = nil) {
        self.image = image
        self.greek = greek
        _lessonID = State(initialValue: LessonCatalog.lessons.first { $0.id == initialLessonID }?.id ?? LessonCatalog.lessons[0].id)
    }
    @State private var result: SketchComparison?
    @State private var contour: SketchComparison?
    @State private var proportionTips: [SketchProportions.Tip] = []
    @State private var message = ""
    @State private var correctRotation = false
    @State private var localContrast = true
    @State private var busy = false
    @State private var generation = UUID()
    private let side = 128
    private var lesson: Lesson { LessonCatalog.lessons.first { $0.id == lessonID } ?? LessonCatalog.lessons[0] }

    var body: some View {
        VStack(alignment:.leading,spacing:12) {
            ArtoraSectionHeading(title: greek ? "Σύγκριση με πρότυπο" : "Compare with reference")
            Picker(greek ? "Μάθημα" : "Lesson",selection:$lessonID) {
                ForEach(LessonCatalog.lessons) { item in Text(item.title(for:greek ? .greek : .english)).tag(item.id) }
            }
            SketchIllustration(lessonID:lessonID,step:lesson.steps.count-1).frame(height:150).background(.white,in:RoundedRectangle(cornerRadius:12))
            Text(greek ? "Χρησιμοποίησε καθαρή, κάθετη φωτογραφία με το σχέδιο με το χαρτί χωρίς σκιές και περιστροφή." : "Use a clear overhead photo with your sketch without shadows or rotation.").font(.caption)
            Toggle(greek ? "Διόρθωση μικρής περιστροφής" : "Correct small rotation", isOn: $correctRotation)
            Toggle(greek ? "Τοπική αντίθεση φωτογραφίας" : "Local photo contrast", isOn: $localContrast)
            Button(greek ? "Σύγκριση" : "Compare") { compare() }.buttonStyle(ArtoraPrimaryButtonStyle()).disabled(busy)
            if busy { ProgressView(greek ? "Επεξεργασία…" : "Analyzing…") }
            if let result {
                Canvas { context,size in
                    let cell = min(size.width,size.height)/CGFloat(side)
                    let ox = (size.width-cell*CGFloat(side))/2
                    let oy = (size.height-cell*CGFloat(side))/2
                    for i in result.missing.indices {
                        guard result.missing[i] || result.extra[i] else { continue }
                        let rect = CGRect(x:ox+CGFloat(i%side)*cell,y:oy+CGFloat(i/side)*cell,width:cell,height:cell)
                        context.fill(Path(rect),with:.color(result.missing[i] ? .orange : .blue))
                    }
                }.frame(height:210).background(.white,in:RoundedRectangle(cornerRadius:12))
                Label(greek ? "Πορτοκαλί: γραμμές προτύπου χωρίς κοντινή αντιστοίχιση" : "Orange: unmatched reference lines",systemImage:"circle.fill").foregroundStyle(.orange)
                Label(greek ? "Μπλε: γραμμές φωτογραφίας χωρίς κοντινή αντιστοίχιση" : "Blue: unmatched photo lines",systemImage:"circle.fill").foregroundStyle(.blue)
                SketchCoachView(result: result, greek: greek, proportionTips: proportionTips, contour: contour)
                Text((greek ? "Κάλυψη προτύπου: " : "Reference coverage: ") + result.referenceCoverage.formatted(.percent.precision(.fractionLength(0))))
            }
            Text(message).font(.caption)
            Text(greek ? "Πειραματική σύγκριση pixels με κανονικοποίηση θέσης και κλίμακας, με προαιρετική μικρή περιστροφή. Δεν αποτελεί βαθμολογία ή AI αξιολόγηση." : "Experimental pixel comparison with position and scale normalization, with optional small rotation. Not a grade or AI assessment.").font(.caption).foregroundStyle(.secondary)
        }.artoraCard()
        .onChange(of:lessonID) { _,_ in invalidate() }
        .onChange(of:correctRotation) { _,_ in invalidate() }
        .onChange(of:localContrast) { _,_ in invalidate() }
        .onDisappear { invalidate() }
    }

    @MainActor private func invalidate() { generation = UUID(); busy = false; result = nil; message = "" }

    @MainActor private func compare() {
        result = nil
        message = ""
        let renderer = ImageRenderer(content:SketchIllustration(lessonID:lessonID,step:lesson.steps.count-1).frame(width:240,height:240).background(.white))
        renderer.scale = 1
        guard let reference = renderer.uiImage,
              let a = mask(reference), let b = mask(image, adaptive: localContrast),
              SketchQuality.assess(b) == .usable else {
            message = greek ? "Δεν βρέθηκε κατάλληλο σχέδιο. Δοκίμασε καλύτερο φωτισμό." : "No suitable sketch detected. Try better lighting."
            return
        }
        let token = UUID(); generation = token; busy = true
        let rotation = correctRotation
        Task { @MainActor in
            let match = await Task.detached(priority: .userInitiated) { SketchRegistration.match(reference:a,drawing:b,correctRotation:rotation) }.value
            guard generation == token else { return }
            busy = false
            guard let match else { message = greek ? "Η σύγκριση δεν ήταν δυνατή." : "Comparison unavailable."; return }
            proportionTips = SketchProportions.tips(reference: a, drawing: SketchRegistration.rotate(b, degrees: match.degrees) ?? b, comparison: match.comparison)
            contour = match.contour
            result = match.comparison
            message = (greek ? "Δοκιμαστική περιστροφή: " : "Trial rotation: ") + "\(match.degrees)°"
        }
    }

    private func mask(_ image:UIImage, adaptive: Bool = false) -> SketchMask? {
        guard image.size.width > 0,image.size.height > 0 else { return nil }
        let format = UIGraphicsImageRendererFormat(); format.scale = 1; format.opaque = true
        let s = CGFloat(side)
        let normalized = UIGraphicsImageRenderer(size:CGSize(width:s,height:s),format:format).image { ctx in
            UIColor.white.setFill(); ctx.fill(CGRect(x:0,y:0,width:s,height:s))
            let scale = min(s/image.size.width,s/image.size.height)
            let w = image.size.width*scale,h = image.size.height*scale
            image.draw(in:CGRect(x:(s-w)/2,y:(s-h)/2,width:w,height:h))
        }
        guard let cg = normalized.cgImage else { return nil }
        var bytes = [UInt8](repeating:255,count:side*side)
        let ok = bytes.withUnsafeMutableBytes { buffer -> Bool in
            guard let ctx = CGContext(data:buffer.baseAddress,width:side,height:side,bitsPerComponent:8,bytesPerRow:side,space:CGColorSpaceCreateDeviceGray(),bitmapInfo:CGImageAlphaInfo.none.rawValue) else { return false }
            ctx.draw(cg,in:CGRect(x:0,y:0,width:s,height:s)); return true
        }
        guard ok else { return nil }
        return adaptive ? SketchLighting.mask(bytes,side:side) : SketchMask(pixels:bytes,side:side)
    }
}
