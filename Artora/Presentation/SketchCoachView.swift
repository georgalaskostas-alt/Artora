import SwiftUI

struct SketchCoachView: View {
    let result: SketchComparison
    let greek: Bool
    var proportionTips: [SketchProportions.Tip] = []
    var contour: SketchComparison? = nil
    @StateObject private var narrator = LessonNarrator()
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ArtoraSectionHeading(title: greek ? "Ο βοηθός σχεδίου" : "Drawing coach")
            Text(greek ? "Το επόμενο βήμα σου" : "Your next step").font(.caption.weight(.semibold))
            ForEach(SketchCoach.advice(for: result, contour: contour), id: \.rawValue) { advice in
                HStack(alignment: .top) {
                    Image(systemName: "pencil.tip").foregroundStyle(ArtoraTheme.accent)
                    Text(advice.text(greek: greek)).frame(maxWidth: .infinity, alignment: .leading)
                }.font(.subheadline).padding(12).background(.white, in: RoundedRectangle(cornerRadius: 12))
            }
            ForEach(RegionalSketchCoach.focus(result), id: \.missing) { region in
                VStack(alignment: .leading, spacing: 5) {
                    Text(region.label(greek: greek)).font(.headline)
                    Text(region.missing
                         ? (greek ? "Έλεγξε τις γραμμές του προτύπου σε αυτή την περιοχή." : "Check the reference lines in this area.")
                         : (greek ? "Σύγκρινε τις πρόσθετες γραμμές σε αυτή την περιοχή." : "Compare the additional lines in this area."))
                        .font(.subheadline)
                }.frame(maxWidth: .infinity, alignment: .leading)
                    .padding(12).background(.white, in: RoundedRectangle(cornerRadius: 12))
            }
            ForEach(proportionTips, id: \.rawValue) { tip in
                Label(tip.text(greek: greek), systemImage: "ruler")
                    .font(.subheadline).padding(12)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.white, in: RoundedRectangle(cornerRadius: 12))
            }
            if let contour, SketchCoach.advice(for: result, contour: contour) != [.retake] {
                Text(greek ? "Αντιστοίχιση εξωτερικού περιγράμματος" : "Exterior contour correspondence").font(.headline)
                ProgressView(value: min(contour.referenceCoverage, contour.drawingCoverage))
                Text(greek ? "Πειραματική μέτρηση κλειστών σχημάτων, όχι βαθμός." : "Experimental closed-shape metric, not a grade.").font(.caption)
            }
            let exercises = CorrectionPlan.exercises(result: result, tips: proportionTips, contour: contour)
            Text(greek ? "Πλάνο εξάσκησης" : "Practice plan").font(.headline)
            ForEach(Array(exercises.enumerated()), id: \.element.rawValue) { index, exercise in
                HStack(alignment: .top, spacing: 10) {
                    Text("\(index + 1)").font(.headline).foregroundStyle(ArtoraTheme.accent)
                    Text(exercise.text(greek: greek)).font(.subheadline)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }.padding(12).background(.white, in: RoundedRectangle(cornerRadius: 12))
            }
            Button {
                narrator.speak((SketchCoach.advice(for: result, contour: contour).map { $0.text(greek: greek) } + proportionTips.map { $0.text(greek: greek) } + exercises.map { $0.text(greek: greek) }).joined(separator: " "), language: greek ? .greek : .english)
            } label: { Label(greek ? "Άκουσε τις συμβουλές" : "Listen to tips", systemImage: "speaker.wave.2") }.buttonStyle(.bordered)
            Text(greek ? "Πειραματικές συμβουλές βάσει αντιστοίχισης γραμμών. Δεν αξιολογούν το ταλέντο ή την ποιότητα του έργου." : "Experimental tips based on line correspondence, not artistic talent or quality.").font(.caption).foregroundStyle(.secondary)
        }.artoraCard(featured: true)
        .onDisappear { narrator.stop() }
    }
}
