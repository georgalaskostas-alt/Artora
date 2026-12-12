import AVFoundation
import Foundation

final class LiveCameraController: ObservableObject {
    enum Status { case idle, requesting, running, denied, unavailable }
    @Published private(set) var status: Status = .idle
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
            self.publish(.idle)
        }
    }

    private func publish(_ value: Status) {
        DispatchQueue.main.async { self.status = value }
    }
}
