import SwiftUI
import PhotosUI
import UIKit
import Vision
import CoreImage
import AVFoundation
import ImageIO

struct PhotoReviewView: View {
    var initialLessonID: String? = nil
    @EnvironmentObject private var progress: ProgressStore
    @EnvironmentObject private var gallery: GalleryStore
    @State private var item: PhotosPickerItem?
    @State private var photo: UIImage?
    @State private var corrected: UIImage?
    @State private var camera = false
    @State private var message = ""
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ArtoraSectionHeading(title: greek ? "Το σχέδιό σου" : "Your drawing", subtitle: greek ? "Φωτογράφισε, σύγκρινε και εξασκήσου." : "Capture, compare and practice.")
                if let lesson = LessonCatalog.lessons.first(where: { $0.id == initialLessonID }) {
                    Label(lesson.title(for: progress.preferredLanguage), systemImage: "book.open").artoraCard(featured: true)
                    Text(greek ? "Η σύγκριση αφορά το τελικό σχέδιο του μαθήματος." : "Comparison uses the final drawing of the lesson.").font(.caption)
                }
                if let image = corrected ?? photo {
                    Image(uiImage: image).resizable().scaledToFit().clipShape(RoundedRectangle(cornerRadius: 16))
                } else {
                    VStack(spacing: 12) {
                        Image(systemName: "doc.viewfinder").font(.system(size: 64)).foregroundStyle(ArtoraTheme.accent)
                        Text(greek ? "Καθαρή φωτογραφία από πάνω, χωρίς σκιές." : "Take a clear overhead photo without shadows.").font(.subheadline)
                    }.frame(maxWidth: .infinity).padding(.vertical, 30).artoraCard()
                }
                PhotosPicker(selection: $item, matching: .images) { Label(greek ? "Επιλογή φωτογραφίας" : "Choose photo", systemImage:"photo") }
                    .buttonStyle(ArtoraPrimaryButtonStyle())
                NavigationLink { LiveDrawingView(greek: greek, initialLessonID: initialLessonID) } label: { Label(greek ? "Ζωντανή καθοδήγηση" : "Live guidance", systemImage: "viewfinder") }.buttonStyle(.bordered)
                if UIImagePickerController.isSourceTypeAvailable(.camera) {
                    Button { requestCamera() } label: { Label(greek ? "Κάμερα" : "Camera", systemImage:"camera") }.buttonStyle(.bordered)
                }
                if let image = corrected ?? photo { VStack { SketchFeedbackView(image: image, greek: greek); ReferenceComparisonView(image: image, greek: greek, initialLessonID: initialLessonID) }.id(ObjectIdentifier(image)) }
                if let image = corrected ?? photo {
                    Button(greek ? "Αποθήκευση στη συλλογή" : "Save to gallery") {
                        do {
                            guard let data = image.jpegData(compressionQuality: 0.8) else { throw CocoaError(.fileWriteUnknown) }
                            try gallery.add(title: greek ? "Σχέδιο σε χαρτί" : "Paper drawing", jpeg: data)
                            message = greek ? "Αποθηκεύτηκε" : "Saved"
                        } catch { message = greek ? "Αποτυχία αποθήκευσης" : "Save failed" }
                    }.buttonStyle(.bordered)
                }
                if let original = photo {
                    NavigationLink { ScrollView { PhotoLessonView(image: original, greek: greek) } } label: { Label(greek ? "Δημιουργία μαθήματος" : "Create lesson", systemImage: "wand.and.stars") }.buttonStyle(.borderedProminent)
                }
                if photo != nil {
                    Button(greek ? "Εντοπισμός χαρτιού" : "Detect paper") { detectPaper() }.buttonStyle(.bordered)
                    Button(greek ? "Αφαίρεση φωτογραφίας" : "Remove photo", role: .destructive) { photo = nil; corrected = nil; item = nil; message = "" }
                }
                if !message.isEmpty { Text(message).font(.subheadline).artoraCard() }
                Text(greek ? "Η εικόνα παραμένει στη συσκευή. Η ανίχνευση χαρτιού δεν αξιολογεί την καλλιτεχνική ποιότητα." : "Your image stays on this device. Paper detection does not grade artistic quality.").font(.footnote).foregroundStyle(ArtoraTheme.muted)
            }.padding(ArtoraTheme.Space.page).frame(maxWidth: 760).frame(maxWidth: .infinity)
        }
        .foregroundStyle(ArtoraTheme.ink)
        .background(ArtoraTheme.paper.ignoresSafeArea())
        .artoraNavigationSurface()
        .navigationTitle(greek ? "Έλεγχος σχεδίου" : "Drawing review")
        .navigationBarTitleDisplayMode(.inline)
        .task(id: item) {
            guard let selected = item else { return }
            do {
                guard let data = try await selected.loadTransferable(type: Data.self), let image = Self.downsample(data) else {
                    if !Task.isCancelled { message = greek ? "Μη υποστηριζόμενη εικόνα." : "Unsupported image." }
                    return
                }
                guard !Task.isCancelled else { return }
                photo = image; corrected = nil; message = ""
            } catch { if !Task.isCancelled { message = greek ? "Αποτυχία εισαγωγής" : "Import failed" } }
        }
        .sheet(isPresented: $camera) { CameraCapture { image in photo = Self.downsample(image.jpegData(compressionQuality:0.9) ?? Data()) ?? image; corrected = nil; message = "" } }
    }
    private static func downsample(_ data: Data) -> UIImage? {
        guard let source = CGImageSourceCreateWithData(data as CFData,nil),
              let cg = CGImageSourceCreateThumbnailAtIndex(source,0,[
                kCGImageSourceCreateThumbnailFromImageAlways:true,
                kCGImageSourceCreateThumbnailWithTransform:true,
                kCGImageSourceThumbnailMaxPixelSize:2048
              ] as CFDictionary) else { return nil }
        return UIImage(cgImage:cg)
    }
    private func requestCamera() {
        switch AVCaptureDevice.authorizationStatus(for:.video) {
        case .authorized: camera = true
        case .notDetermined:
            Task { @MainActor in
                if await AVCaptureDevice.requestAccess(for:.video) { camera = true }
                else { message = greek ? "Δεν δόθηκε άδεια κάμερας. Μπορείς να την αλλάξεις στις Ρυθμίσεις." : "Camera access denied. You can change it in Settings." }
            }
        default: message = greek ? "Η κάμερα δεν επιτρέπεται. Έλεγξε τις Ρυθμίσεις." : "Camera access unavailable. Check Settings."
        }
    }
    private func detectPaper() {
        guard let photo else { return }
        let format = UIGraphicsImageRendererFormat(); format.scale = 1
        let ratio = min(1, 1600 / max(photo.size.width, photo.size.height))
        let size = CGSize(width: photo.size.width * ratio, height: photo.size.height * ratio)
        let normalized = UIGraphicsImageRenderer(size: size, format: format).image { _ in photo.draw(in: CGRect(origin:.zero,size:size)) }
        guard let cg = normalized.cgImage else { return }
        let request = VNDetectRectanglesRequest()
        request.maximumObservations = 1
        request.minimumConfidence = 0.6
        request.minimumSize = 0.25
        do {
            try VNImageRequestHandler(cgImage: cg).perform([request])
            guard let rect = request.results?.first else { message = greek ? "Δεν εντοπίστηκε καθαρό περίγραμμα χαρτιού." : "No clear paper boundary detected."; return }
            let input = CIImage(cgImage: cg)
            func point(_ p: CGPoint) -> CIVector { CIVector(x:p.x * input.extent.width,y:p.y * input.extent.height) }
            let output = input.applyingFilter("CIPerspectiveCorrection", parameters: ["inputTopLeft":point(rect.topLeft),"inputTopRight":point(rect.topRight),"inputBottomLeft":point(rect.bottomLeft),"inputBottomRight":point(rect.bottomRight)])
            if let result = CIContext().createCGImage(output, from: output.extent) {
                corrected = UIImage(cgImage:result)
                message = greek ? "Διορθώθηκε η προοπτική. Έλεγξε ότι το χαρτί εντοπίστηκε σωστά." : "Perspective corrected. Check that the paper was detected correctly."
            }
        } catch { message = greek ? "Αποτυχία ανίχνευσης" : "Detection failed" }
    }
}
private struct CameraCapture: UIViewControllerRepresentable {
    @Environment(\.dismiss) private var dismiss
    let onImage: (UIImage) -> Void
    func makeCoordinator() -> Coordinator { Coordinator(parent:self) }
    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }
    func updateUIViewController(_ controller: UIImagePickerController, context: Context) {}
    final class Coordinator: NSObject, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
        let parent: CameraCapture
        init(parent: CameraCapture) { self.parent = parent }
        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) { parent.dismiss() }
        func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey:Any]) {
            if let image = info[.originalImage] as? UIImage { parent.onImage(image) }
            parent.dismiss()
        }
    }
}
