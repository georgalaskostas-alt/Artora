import SwiftUI
import PencilKit

struct StudioView: View {
    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var gallery: GalleryStore
    @State private var canvas = PKCanvasView()
    @State private var color: Color = .black
    @State private var width = 4.0
    @State private var eraser = false
    @State private var ink: PKInkingTool.InkType = .pencil
    @State private var focus = false
    @State private var loaded = false
    private let palette: [Color] = [.black, .gray, .brown, .red, .orange, .green, .blue, .purple]
    @State private var showClear = false
    @State private var status = ""
    private var greek: Bool { progress.preferredLanguage == .greek }
    private var file: URL { URL.documentsDirectory.appendingPathComponent("studio.pkdrawing") }
    var body: some View {
        VStack(spacing: 12) {
            if !focus {
                ArtoraSectionHeading(title: greek ? "Ο δημιουργικός σου χώρος" : "Your creative space", subtitle: greek ? "Δώσε μορφή στη φαντασία σου." : "Give shape to your imagination.")
            }
            HStack(spacing: 8) {
                tool("pencil.tip", greek ? "Μολύβι" : "Pencil", selected: !eraser && ink == .pencil) { ink = .pencil; eraser = false }
                tool("pencil", greek ? "Στυλό" : "Pen", selected: !eraser && ink == .pen) { ink = .pen; eraser = false }
                tool("highlighter", greek ? "Μαρκαδόρος" : "Marker", selected: !eraser && ink == .marker) { ink = .marker; eraser = false }
                tool("eraser", greek ? "Γόμα" : "Eraser", selected: eraser) { eraser.toggle() }
                Spacer(minLength: 0)
                tool(focus ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right", greek ? "Συγκέντρωση" : "Focus", selected: focus) { focus.toggle() }
            }
            if !focus {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(palette.indices, id: \.self) { index in
                            Button { color = palette[index]; eraser = false } label: {
                                Circle().fill(palette[index]).frame(width: 28, height: 28)
                                    .padding(8)
                                    .overlay { Circle().strokeBorder(color == palette[index] ? ArtoraTheme.accent : Color.clear, lineWidth: 2) }
                            }.buttonStyle(.plain)
                                .accessibilityLabel((greek ? ["Μαύρο","Γκρι","Καφέ","Κόκκινο","Πορτοκαλί","Πράσινο","Μπλε","Μωβ"] : ["Black","Gray","Brown","Red","Orange","Green","Blue","Purple"])[index])
                                .accessibilityAddTraits(color == palette[index] ? .isSelected : [])
                        }
                        ColorPicker(greek ? "Άλλο χρώμα" : "Custom color", selection: $color, supportsOpacity: false).labelsHidden()
                    }
                }
                HStack {
                    Text(greek ? "Πάχος" : "Width").font(.caption)
                    Slider(value: $width, in: 1...20).accessibilityLabel(greek ? "Πάχος γραμμής" : "Stroke width")
                    Text(width.formatted(.number.precision(.fractionLength(1)))).font(.caption.monospacedDigit())
                }
            }
            HStack {
                tool("arrow.uturn.backward", greek ? "Αναίρεση" : "Undo") { canvas.undoManager?.undo() }
                tool("arrow.uturn.forward", greek ? "Επανάληψη" : "Redo") { canvas.undoManager?.redo() }
                Spacer()
                tool("trash", greek ? "Καθαρισμός" : "Clear") { showClear = true }
            }
            StudioCanvas(canvas: canvas, color: color, width: width, eraser: eraser, ink: ink)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay { RoundedRectangle(cornerRadius: 18).strokeBorder(ArtoraTheme.accent.opacity(0.25)).allowsHitTesting(false) }
            Button(greek ? "Αποθήκευση" : "Save drawing") { save() }.buttonStyle(ArtoraPrimaryButtonStyle())
            if !focus {
            Button(greek ? "Προσθήκη στη συλλογή" : "Add to gallery") {
                guard !canvas.drawing.strokes.isEmpty else { return }
                let bounds = canvas.drawing.bounds.insetBy(dx: -12, dy: -12)
                guard bounds.width > 0, bounds.height > 0 else { return }
                let scale = min(1, 1200 / max(bounds.width, bounds.height))
                let image = canvas.drawing.image(from: bounds, scale: scale)
                let format = UIGraphicsImageRendererFormat(); format.opaque = true; format.scale = 1
                let flattened = UIGraphicsImageRenderer(size: image.size, format: format).image { ctx in
                    UIColor.white.setFill(); ctx.fill(CGRect(origin: .zero, size: image.size)); image.draw(at: .zero)
                }
                do {
                    guard let data = flattened.jpegData(compressionQuality: 0.85) else { throw CocoaError(.fileWriteUnknown) }
                    try gallery.add(title: greek ? "Ψηφιακό σχέδιο" : "Digital drawing", jpeg: data)
                    status = greek ? "Αποθηκεύτηκε στη συλλογή" : "Saved to gallery"
                } catch { status = greek ? "Αποτυχία αποθήκευσης" : "Save failed" }
            }.buttonStyle(.bordered)
            }
            if !status.isEmpty { Text(status).font(.caption) }
        }
        .padding(focus ? 8 : ArtoraTheme.Space.medium)
        .foregroundStyle(ArtoraTheme.ink)
        .background(ArtoraTheme.paper.ignoresSafeArea())
        .artoraNavigationSurface()
        .navigationTitle(greek ? "Εργαστήριο" : "Studio")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(focus ? .hidden : .visible, for: .navigationBar)
        .toolbar(focus ? .hidden : .visible, for: .tabBar)
        .onAppear {
            guard !loaded else { return }
            loaded = true
            if FileManager.default.fileExists(atPath: file.path) {
                do { canvas.drawing = try PKDrawing(data: Data(contentsOf: file)) }
                catch { status = greek ? "Αδυναμία φόρτωσης σχεδίου" : "Could not load drawing" }
            }
        }
        .confirmationDialog(greek ? "Διαγραφή σχεδίου;" : "Clear drawing?", isPresented: $showClear) {
            Button(greek ? "Διαγραφή" : "Clear", role: .destructive) { canvas.drawing = PKDrawing(); save() }
        }
    }
    private func tool(_ icon: String, _ label: String, selected: Bool = false, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon).font(.title3)
                .frame(minWidth: 44, minHeight: 44)
                .foregroundStyle(selected ? Color.white : ArtoraTheme.ink)
                .background(selected ? ArtoraTheme.forest : ArtoraTheme.surface, in: RoundedRectangle(cornerRadius: 12))
        }.buttonStyle(.plain).accessibilityLabel(label)
            .accessibilityAddTraits(selected ? .isSelected : [])
    }
    private func save() {
        do { try canvas.drawing.dataRepresentation().write(to: file, options: .atomic); status = greek ? "Αποθηκεύτηκε" : "Saved" }
        catch { status = greek ? "Αποτυχία αποθήκευσης" : "Save failed" }
    }
}
private struct StudioCanvas: UIViewRepresentable {
    let canvas: PKCanvasView
    let color: Color
    let width: Double
    let eraser: Bool
    let ink: PKInkingTool.InkType
    func makeUIView(context: Context) -> PKCanvasView {
        canvas.backgroundColor = .white
        canvas.isOpaque = true
        canvas.drawingPolicy = .anyInput
        return canvas
    }
    func updateUIView(_ view: PKCanvasView, context: Context) {
        if eraser { view.tool = PKEraserTool(.vector) }
        else { view.tool = PKInkingTool(ink, color: UIColor(color), width: CGFloat(width)) }
    }
}
