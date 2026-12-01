import SwiftUI

struct SketchCoachView: View {
    let result: SketchComparison
    let greek: Bool
    @StateObject private var narrator = LessonNarrator()
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ArtoraSectionHeading(title: greek ? "Ο βοηθός σχεδίου" : "Drawing coach")
            Text(greek ? "Το επόμενο βήμα σου" : "Your next step").font(.caption.weight(.semibold))
            ForEach(SketchCoach.advice(for: result), id: \.rawValue) { advice in
                HStack(alignment: .top) {
                    Image(systemName: "pencil.tip").foregroundStyle(ArtoraTheme.accent)
                    Text(advice.text(greek: greek)).frame(maxWidth: .infinity, alignment: .leading)
                }.font(.subheadline).padding(12).background(.white, in: RoundedRectangle(cornerRadius: 12))
            }
            Button {
                narrator.speak(SketchCoach.advice(for: result).map { $0.text(greek: greek) }.joined(separator: " "), language: greek ? .greek : .english)
            } label: { Label(greek ? "Άκουσε τις συμβουλές" : "Listen to tips", systemImage: "speaker.wave.2") }.buttonStyle(.bordered)
            Text(greek ? "Πειραματικές συμβουλές βάσει αντιστοίχισης γραμμών. Δεν αξιολογούν το ταλέντο ή την ποιότητα του έργου." : "Experimental tips based on line correspondence, not artistic talent or quality.").font(.caption).foregroundStyle(.secondary)
        }.artoraCard(featured: true)
        .onDisappear { narrator.stop() }
    }
}
