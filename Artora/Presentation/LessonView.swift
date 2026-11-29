import SwiftUI

struct LessonView: View {
    let lesson: Lesson

    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.dismiss) private var dismiss
    @State private var currentStep = 0
    @State private var replayID = UUID()
    @State private var reveal: CGFloat = 0
    @State private var showGuides = true
    @AppStorage("artora.graphite") private var graphite = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @StateObject private var narrator = LessonNarrator()

    private var language: LearningLanguage { progress.preferredLanguage }

    var body: some View {
        ScrollView {
        VStack(spacing: 20) {
            HStack {
                Text(language == .greek ? "Βήμα \(currentStep + 1) από \(lesson.steps.count)" : "Step \(currentStep + 1) of \(lesson.steps.count)")
                    .font(.subheadline.weight(.semibold))
                    Text("\(Int(Double(currentStep + 1) / Double(lesson.steps.count) * 100))%")
                    .font(.subheadline.monospacedDigit())
            }
            ProgressView(value: Double(currentStep + 1), total: Double(lesson.steps.count))
                .tint(ArtoraTheme.accent)

            Spacer()
            SketchIllustration(lessonID: lesson.id, step: currentStep, reveal: reveal, teachingStyle: true, showGuides: showGuides, graphite: graphite)
                .frame(maxWidth: .infinity)
                .frame(height: 280)
                .background(.white, in: RoundedRectangle(cornerRadius: 24))
                .overlay { RoundedRectangle(cornerRadius: 24).strokeBorder(ArtoraTheme.soft, lineWidth: 1) }
                .accessibilityHidden(true)

            Button { replayID = UUID() } label: {
                Label(language == .greek ? "Επανάληψη επίδειξης" : "Replay demonstration", systemImage: "arrow.counterclockwise")
                    .font(.subheadline.weight(.semibold))
            }
            .tint(ArtoraTheme.accent)

            Toggle(language == .greek ? "Υφή μολυβιού" : "Pencil texture", isOn: $graphite)
                .font(.subheadline)
                .tint(ArtoraTheme.accent)

            if SketchIllustration.paths(for: lesson.id).indices.contains(where: {
                IllustrationStroke.role(lessonID: lesson.id, step: $0) == .construction
            }) {
                Toggle(language == .greek ? "Βοηθητικές γραμμές" : "Construction guides", isOn: $showGuides)
                    .font(.subheadline)
                    .tint(ArtoraTheme.accent)
            }

            HStack(spacing: 6) {
                ForEach(lesson.steps.indices, id: \.self) { index in
                    Capsule().fill(index <= currentStep ? ArtoraTheme.accent : ArtoraTheme.soft).frame(height: 5)
                }
            }.accessibilityHidden(true)
            Text(lesson.steps[currentStep].instruction(for: language))
                .font(.system(size: 25, weight: .medium, design: .serif))
                .multilineTextAlignment(.center)
                .foregroundStyle(ArtoraTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            Text(language == .greek ? "Σχεδίασε στο χαρτί σου και προχώρα όταν είσαι έτοιμος." : "Draw on paper and continue when you're ready.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button { narrator.speak(lesson.steps[currentStep].instruction(for: language), language: language) } label: { Label(language == .greek ? "Άκουσε την οδηγία" : "Listen to instruction", systemImage: "speaker.wave.2") }
            Spacer()

            HStack(spacing: 12) {
                if currentStep > 0 {
                    Button(language == .greek ? "Πίσω" : "Back") { currentStep -= 1 }
                        .buttonStyle(.bordered)
                        .tint(ArtoraTheme.accent)
                }
                Button {
                    if currentStep < lesson.steps.count - 1 {
                        currentStep += 1
                    } else {
                        progress.complete(lesson)
                        dismiss()
                    }
                } label: {
                    Text(currentStep == lesson.steps.count - 1
                         ? (language == .greek ? "Ολοκλήρωση" : "Finish lesson")
                         : (language == .greek ? "Επόμενο βήμα" : "Next step"))
                        .frame(maxWidth: .infinity).padding(.vertical, 9)
                }
                .buttonStyle(.borderedProminent)
                .foregroundStyle(.white)
                .tint(ArtoraTheme.accent)
            }
        }
        .padding(24)
        }
        .foregroundStyle(ArtoraTheme.ink)
        .background(ArtoraTheme.paper.ignoresSafeArea())
        .navigationTitle(lesson.title(for: language))
        .navigationBarTitleDisplayMode(.inline)
        .onDisappear { narrator.stop() }
        .onChange(of: currentStep) { _, _ in narrator.stop(); replayID = UUID() }
        .task(id: replayID) {
            if reduceMotion { reveal = 1; return }
            reveal = 0
            let start = ContinuousClock.now
            while !Task.isCancelled {
                let elapsed = start.duration(to: .now).components
                let seconds = Double(elapsed.seconds) + Double(elapsed.attoseconds) / 1e18
                reveal = CGFloat(min(1, seconds / 2.4))
                if reveal >= 1 { break }
                do { try await Task.sleep(for: .milliseconds(16)) } catch { return }
            }
        }
    }
}
