import SwiftUI
import AVFoundation
import UIKit

private final class CameraPreviewSurface: UIView {
    override class var layerClass: AnyClass { AVCaptureVideoPreviewLayer.self }
    var preview: AVCaptureVideoPreviewLayer { layer as! AVCaptureVideoPreviewLayer }
    var corners: PaperCorners?
    private let outline = CAShapeLayer()
    override func layoutSubviews() {
        super.layoutSubviews()
        if outline.superlayer == nil { layer.addSublayer(outline) }
        outline.frame = bounds
        outline.fillColor = UIColor.clear.cgColor
        outline.strokeColor = UIColor.systemGreen.cgColor
        outline.lineWidth = 2
        guard let corners else { outline.path = nil; return }
        let points = corners.points.map { preview.layerPointConverted(fromCaptureDevicePoint: $0) }
        let path = UIBezierPath()
        path.move(to: points[0])
        for p in points.dropFirst() { path.addLine(to: p) }
        path.close()
        outline.path = path.cgPath
    }
}

private struct LiveCameraPreview: UIViewRepresentable {
    let session: AVCaptureSession
    let corners: PaperCorners?
    func makeUIView(context: Context) -> UIView {
        let view = CameraPreviewSurface()
        view.preview.session = session
        view.preview.videoGravity = .resizeAspectFill
        return view
    }
    func updateUIView(_ uiView: UIView, context: Context) {
        guard let view = uiView as? CameraPreviewSurface else { return }
        view.corners = corners
        view.setNeedsLayout()
    }
}

struct LiveDrawingView: View {
    let greek: Bool
    let initialLessonID: String?
    @StateObject private var camera = LiveCameraController()
    @Environment(\.scenePhase) private var scenePhase
    @State private var visible = false
    @State private var showRectified = false
    @State private var opacity = 0.45
    @State private var lessonID = ""
    private var lesson: Lesson { LessonCatalog.lessons.first { $0.id == lessonID } ?? LessonCatalog.lessons[0] }
    var body: some View {
        VStack(spacing: 12) {
            Picker(greek ? "Πρότυπο" : "Reference", selection: $lessonID) {
                ForEach(LessonCatalog.lessons) { item in
                    Text(item.title(for: greek ? .greek : .english)).tag(item.id)
                }
            }
            ZStack {
                Color.black
                if camera.status == .running {
                    if showRectified {
                        if let paper = camera.rectifiedPaper {
                            Image(decorative: paper, scale: 1).resizable().scaledToFit()
                                .overlay {
                                    SketchIllustration(lessonID: lesson.id, step: lesson.steps.count-1)
                                        .padding(24).opacity(opacity).allowsHitTesting(false)
                                }
                        } else { Text(greek ? "Αναζήτηση χαρτιού…" : "Looking for paper…").foregroundStyle(.white) }
                    } else {
                        LiveCameraPreview(session: camera.session, corners: camera.corners)
                        SketchIllustration(lessonID: lesson.id, step: lesson.steps.count-1)
                            .padding(24).opacity(opacity).allowsHitTesting(false)
                    }
                } else {
                    Text(statusText).foregroundStyle(.white).padding()
                }
            }.clipShape(RoundedRectangle(cornerRadius: 16))
            if camera.status == .running {
                Label(camera.paperDetected
                      ? (greek ? "Εντοπίστηκε πιθανό χαρτί" : "Possible paper detected")
                      : (greek ? "Αναζήτηση χαρτιού…" : "Looking for paper…"),
                      systemImage: camera.paperDetected ? "checkmark.viewfinder" : "viewfinder")
                    .font(.subheadline)
                    .foregroundStyle(camera.paperDetected ? ArtoraTheme.accent : ArtoraTheme.muted)
            }
            Toggle(greek ? "Διορθωμένη προοπτική" : "Rectified paper", isOn: $showRectified)
            Text(greek ? "Διαφάνεια προτύπου" : "Reference opacity")
            Slider(value: $opacity, in: 0...1)
            Text(greek ? "Χειροκίνητη υπέρθεση. Δεν έχει ακόμη ευθυγραμμιστεί με το χαρτί." : "Manual overlay. Not yet registered to the paper.")
                .font(.caption).foregroundStyle(.secondary)
        }.padding()
        .navigationTitle(greek ? "Ζωντανή καθοδήγηση" : "Live guidance")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .onAppear {
            visible = true
            lessonID = LessonCatalog.lessons.first { $0.id == initialLessonID }?.id ?? LessonCatalog.lessons[0].id
            if scenePhase == .active { camera.start() }
        }
        .onDisappear { visible = false; camera.stop() }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active && visible { camera.start() } else { camera.stop() }
        }
    }
    private var statusText: String {
        switch camera.status {
        case .denied: return greek ? "Η άδεια κάμερας δεν δόθηκε. Έλεγξε τις Ρυθμίσεις." : "Camera access denied. Check Settings."
        case .unavailable: return greek ? "Η κάμερα δεν είναι διαθέσιμη." : "Camera unavailable."
        default: return greek ? "Εκκίνηση κάμερας…" : "Starting camera…"
        }
    }
}
