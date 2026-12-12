import AVFoundation
import Foundation
import Combine
import Vision
import CoreImage

final class LiveCameraController: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    enum Status { case idle, requesting, running, denied, unavailable }
    @Published private(set) var status: Status = .idle
    @Published private(set) var paperDetected = false
    @Published private(set) var corners: PaperCorners?
    @Published private(set) var rectifiedPaper: CGImage?
    private let imageContext = CIContext()
    private var previousCorners: PaperCorners?
    private let output = AVCaptureVideoDataOutput()
    private var lastAnalysis = -Double.infinity
    let session = AVCaptureSession()
    private let queue = DispatchQueue(label: "artora.live.camera")
    private var configured = false
    private var wanted = false
    private var generation = 0

    func start() {
        queue.async {
            self.wanted = true
            self.generation += 1
            let token = self.generation
            switch AVCaptureDevice.authorizationStatus(for: .video) {
            case .authorized: self.run(token)
            case .notDetermined:
                self.publish(.requesting)
                AVCaptureDevice.requestAccess(for: .video) { granted in
                    self.queue.async {
                        guard self.wanted, self.generation == token else { return }
                        if granted { self.run(token) } else { self.publish(.denied) }
                    }
                }
            default: self.publish(.denied)
            }
        }
    }

    private func run(_ token: Int) {
        guard wanted, generation == token else { return }
        if !configured {
            guard let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .back),
                  let input = try? AVCaptureDeviceInput(device: device) else { publish(.unavailable); return }
            session.beginConfiguration()
            if session.canSetSessionPreset(.high) { session.sessionPreset = .high }
            guard session.canAddInput(input) else {
                session.commitConfiguration(); publish(.unavailable); return
            }
            session.addInput(input)
            guard session.canAddOutput(output) else {
                session.removeInput(input); session.commitConfiguration(); publish(.unavailable); return
            }
            output.alwaysDiscardsLateVideoFrames = true
            output.setSampleBufferDelegate(self, queue: queue)
            session.addOutput(output)
            session.commitConfiguration()
            configured = true
        }
        if !session.isRunning { session.startRunning() }
        publish(session.isRunning ? .running : .unavailable)
    }

    func stop() {
        queue.async {
            self.wanted = false
            self.generation += 1
            if self.session.isRunning { self.session.stopRunning() }
            self.lastAnalysis = -Double.infinity
            self.previousCorners = nil
            DispatchQueue.main.async { self.paperDetected = false; self.corners = nil; self.rectifiedPaper = nil }
            self.publish(.idle)
        }
    }

    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard wanted, let buffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }
        let now = ProcessInfo.processInfo.systemUptime
        guard now - lastAnalysis >= 0.5 else { return }
        lastAnalysis = now
        let request = VNDetectRectanglesRequest()
        request.maximumObservations = 1
        request.minimumConfidence = 0.7
        request.minimumSize = 0.3
        request.minimumAspectRatio = 0.4
        var candidate: PaperCorners?
        do {
            try VNImageRequestHandler(cvPixelBuffer: buffer, orientation: .up).perform([request])
            if let rect = request.results?.first {
                candidate = PaperCorners([rect.topLeft,rect.topRight,rect.bottomRight,rect.bottomLeft].map { CGPoint(x:$0.x,y:1-$0.y) })
            }
        } catch { candidate = nil }
        let tracked = candidate?.smoothed(from: previousCorners)
        previousCorners = tracked
        let rectified = candidate.flatMap { PaperRectifier.rectify(CIImage(cvPixelBuffer: buffer), corners: $0, context: imageContext) }
        DispatchQueue.main.async { self.corners = tracked; self.paperDetected = tracked != nil; self.rectifiedPaper = rectified }
    }

    private func publish(_ value: Status) {
        DispatchQueue.main.async { self.status = value }
    }
}
