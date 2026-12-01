import SwiftUI

struct LessonView: View {
    let lesson: Lesson

    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.dismiss) private var dismiss
    @State private var currentStep = 0
    @State private var reveal: CGFloat = 0
    @State private var playing = true
    @State private var expanded = false
    @State private var toolsExpanded = false
    @State private var reviewPresented = false
    @AppStorage("artora.playbackSpeed") private var speed = 1.0
    @State private var showGuides = true
    @AppStorage("artora.graphite") private var graphite = true
    @AppStorage("artora.shading") private var shading = true
    @AppStorage("artora.pencilGrade") private var pencilGrade = PencilGrade.hb
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @StateObject private var narrator = LessonNarrator()

    private var language: LearningLanguage { progress.preferredLanguage }

    var body: some View {
        ScrollView {
        VStack(spacing: 12) {
            HStack {
                Text(lesson.category.name(for: language).uppercased()).font(ArtoraTheme.eyebrow).tracking(2)
                Spacer()
                Text("\(currentStep + 1)/\(lesson.steps.count)").font(.headline.monospacedDigit())
            }.foregroundStyle(ArtoraTheme.accent)
            HStack(spacing: 6) {
                ForEach(lesson.steps.indices, id: \.self) { index in
                    Button { currentStep = index } label: {
                        Text(String(index + 1)).font(.caption.bold())
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .foregroundStyle(index == currentStep ? Color.white : ArtoraTheme.ink)
                            .background(index == currentStep ? ArtoraTheme.forest : ArtoraTheme.soft,
                                        in: RoundedRectangle(cornerRadius: 10))
                    }.buttonStyle(.plain)
                        .accessibilityLabel((language == .greek ? "Βήμα " : "Step ") + String(index + 1))
                        .accessibilityAddTraits(index == currentStep ? .isSelected : [])
                }
            }
            SketchIllustration(lessonID: lesson.id, step: currentStep, reveal: reveal, teachingStyle: true, showGuides: showGuides, graphite: graphite, shading: shading && ShadingRenderer.supports(lesson.id), pencilGrade: pencilGrade)
                .frame(maxWidth: .infinity)
                .frame(height: expanded ? 440 : 280)
                .background(.white, in: RoundedRectangle(cornerRadius: 24))
                .overlay { RoundedRectangle(cornerRadius: 24).strokeBorder(ArtoraTheme.soft, lineWidth: 1) }
                .accessibilityHidden(true)

            VStack(spacing: 6) {
                HStack(spacing: 12) {
                    Button {
                        reveal = reduceMotion ? 1 : 0
                        playing = !reduceMotion
                    } label: {
                        Image(systemName: "arrow.counterclockwise").frame(minWidth: 44, minHeight: 44)
                    }
                    .accessibilityLabel(language == .greek ? "Επανάληψη" : "Replay")
                    Button {
                        if reveal >= 1 { reveal = 0; playing = true }
                        else { playing.toggle() }
                    } label: {
                        Image(systemName: playing && reveal < 1 ? "pause.fill" : "play.fill")
                            .frame(width: 44, height: 44)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(.white)
                    .background(ArtoraTheme.forest, in: RoundedRectangle(cornerRadius: 12))
                    .disabled(reduceMotion)
                    .accessibilityLabel(playing && reveal < 1 ? (language == .greek ? "Παύση" : "Pause") : (language == .greek ? "Αναπαραγωγή" : "Play"))
                    Button { expanded.toggle() } label: {
                        Image(systemName: expanded ? "arrow.down.right.and.arrow.up.left" : "arrow.up.left.and.arrow.down.right")
                            .frame(minWidth: 44, minHeight: 44)
                    }
                    .accessibilityLabel(language == .greek ? "Μέγεθος καμβά" : "Canvas size")
                }
                Slider(value: Binding(get: { Double(reveal) }, set: {
                    playing = false
                    reveal = CGFloat($0)
                }), in: 0...1)
                .accessibilityLabel(language == .greek ? "Πορεία επίδειξης" : "Demonstration progress")
                .disabled(reduceMotion)
                Picker(language == .greek ? "Ταχύτητα" : "Speed", selection: $speed) {
                    Text("0.5×").tag(0.5)
                    Text("1×").tag(1.0)
                    Text("1.5×").tag(1.5)
                    Text("2×").tag(2.0)
                }
                .pickerStyle(.segmented)
                .disabled(reduceMotion)
            }
            .padding(12)
            .background(ArtoraTheme.soft, in: RoundedRectangle(cornerRadius: 18))
            .tint(ArtoraTheme.accent)

            Text(lesson.steps[currentStep].instruction(for: language))
                .font(.headline)
                .multilineTextAlignment(.leading)
                .foregroundStyle(ArtoraTheme.ink)
                .fixedSize(horizontal: false, vertical: true)

            Text(language == .greek ? "Σχεδίασε στο χαρτί σου και προχώρα όταν είσαι έτοιμος." : "Draw on paper and continue when you're ready.")
                .font(.subheadline)
                .foregroundStyle(ArtoraTheme.muted)
                .multilineTextAlignment(.center)
            DisclosureGroup(language == .greek ? "Εργαλεία σχεδίασης" : "Drawing tools", isExpanded: $toolsExpanded) {
                VStack(alignment: .leading, spacing: 12) {
            Toggle(language == .greek ? "Υφή μολυβιού" : "Pencil texture", isOn: $graphite)
                .font(.subheadline)
                .tint(ArtoraTheme.accent)

            if ShadingRenderer.supports(lesson.id) {
                Toggle(language == .greek ? "Τονική σκίαση" : "Tonal shading", isOn: $shading)
                    .tint(ArtoraTheme.accent)
                if shading {
                    Picker(language == .greek ? "Μολύβι σκίασης" : "Shading pencil", selection: $pencilGrade) {
                        ForEach(PencilGrade.allCases, id: \.self) { grade in
                            Text(grade.rawValue).tag(grade)
                        }
                    }
                    .pickerStyle(.segmented)
                    .accessibilityLabel(language == .greek ? "Σκληρότητα μολυβιού" : "Pencil grade")
                }
            }

            if SketchIllustration.paths(for: lesson.id).indices.contains(where: {
                IllustrationStroke.role(lessonID: lesson.id, step: $0) == .construction
            }) {
                Toggle(language == .greek ? "Βοηθητικές γραμμές" : "Construction guides", isOn: $showGuides)
                    .font(.subheadline)
                    .tint(ArtoraTheme.accent)
            }

                }.padding(.top, 12)
            }.artoraCard()
            Button { narrator.speak(lesson.steps[currentStep].instruction(for: language), language: language) } label: { Label(language == .greek ? "Άκουσε την οδηγία" : "Listen to instruction", systemImage: "speaker.wave.2") }
            Button { playing = false; narrator.stop(); reviewPresented = true } label: {
                Label(language == .greek ? "Έλεγξε το σχέδιό σου" : "Review your drawing", systemImage: "viewfinder")
            }.buttonStyle(.bordered)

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
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(ArtoraPrimaryButtonStyle())
            }
        }
        .padding(ArtoraTheme.Space.page)
        .frame(maxWidth: 760)
        .frame(maxWidth: .infinity)
        }
        .foregroundStyle(ArtoraTheme.ink)
        .background(ArtoraTheme.paper.ignoresSafeArea())
        .artoraNavigationSurface()
        .navigationTitle(lesson.title(for: language))
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .sheet(isPresented: $reviewPresented) {
            NavigationStack {
                PhotoReviewView(initialLessonID: lesson.id).toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button(language == .greek ? "Κλείσιμο" : "Close") { reviewPresented = false }
                    }
                }
            }
        }
        .onDisappear { narrator.stop() }
        .onChange(of: currentStep) { _, _ in
            narrator.stop()
            reveal = reduceMotion ? 1 : 0
            playing = !reduceMotion
        }
        .onChange(of: reduceMotion) { _, enabled in
            if enabled { reveal = 1; playing = false }
        }
        .task(id: playing) {
            if reduceMotion { reveal = 1; playing = false; return }
            guard playing else { return }
            var last = ContinuousClock.now
            while !Task.isCancelled && playing {
                do { try await Task.sleep(for: .milliseconds(16)) } catch { return }
                guard !Task.isCancelled else { return }
                let now = ContinuousClock.now
                let elapsed = last.duration(to: now).components
                last = now
                if playing && !reduceMotion {
                    let seconds = Double(elapsed.seconds) + Double(elapsed.attoseconds) / 1e18
                    reveal = CGFloat(LessonPlayback.advance(Double(reveal), elapsed: min(0.1, seconds), speed: speed))
                    if reveal >= 1 { playing = false }
                }
            }
        }
    }
}
