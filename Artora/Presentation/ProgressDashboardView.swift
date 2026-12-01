import SwiftUI

struct ProgressDashboardView: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.interest") private var interest = ""
    @AppStorage("artora.level") private var level = 1
    @AppStorage("artora.practiceMinutes") private var practiceMinutes = 15
    var showIntroduction: () -> Void
    private var greek: Bool { progress.preferredLanguage == .greek }
    private func tr(_ en: String, _ el: String) -> String { greek ? el : en }
    private var completed: [Lesson] { LessonCatalog.lessons.filter { progress.isComplete($0) } }
    private var rate: Double { progress.completionRate(for: LessonCatalog.lessons) }
    private var milestones: [Int] { [1,5,10,20,50] }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ArtoraSectionHeading(title: tr("Your artistic journey", "Η καλλιτεχνική σου πορεία"), subtitle: tr("Celebrate every step forward.", "Κάθε βήμα έχει αξία."))
                HStack(spacing: 20) {
                    ZStack {
                        Circle().stroke(Color.white.opacity(0.2), lineWidth: 10)
                        Circle().trim(from: 0, to: CGFloat(rate)).stroke(ArtoraTheme.gold, style: StrokeStyle(lineWidth: 10, lineCap: .round)).rotationEffect(.degrees(-90))
                        Text(rate.formatted(.percent.precision(.fractionLength(0)))).font(.title2.bold().monospacedDigit())
                    }.frame(width: 100, height: 100).accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(completed.count) / \(LessonCatalog.lessons.count)").font(.largeTitle.bold().monospacedDigit())
                        Text(tr("Completed lessons", "Ολοκληρωμένα μαθήματα")).font(.subheadline)
                    }
                    Spacer(minLength: 0)
                }.padding(20).foregroundStyle(.white).background(ArtoraTheme.forest, in: RoundedRectangle(cornerRadius: 24))
                ArtoraSectionHeading(title: tr("Your practice goal", "Ο στόχος εξάσκησής σου"))
                VStack(alignment: .leading, spacing: 12) {
                    Picker(tr("Minutes per day", "Λεπτά την ημέρα"), selection: $practiceMinutes) {
                        ForEach([5,15,30], id: \.self) { Text("\($0) " + tr("min", "λεπτά")).tag($0) }
                    }.pickerStyle(.segmented)
                    Text(tr("A personal intention, not tracked practice time.", "Προσωπικός στόχος, όχι καταγεγραμμένος χρόνος εξάσκησης.")).font(.caption).foregroundStyle(ArtoraTheme.muted)
                }.artoraCard()
                ArtoraSectionHeading(title: tr("Collection progress", "Πρόοδος ανά συλλογή"))
                VStack(spacing: 16) {
                    ForEach(LessonCategory.allCases) { category in
                        let lessons = LessonCatalog.lessons.filter { $0.category == category }
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Label(category.name(for: progress.preferredLanguage), systemImage: category.symbol)
                                Spacer()
                                Text("\(lessons.filter { progress.isComplete($0) }.count)/\(lessons.count)").monospacedDigit()
                            }.font(.subheadline)
                            ProgressView(value: progress.completionRate(for: lessons)).tint(ArtoraTheme.accent)
                        }
                    }
                }.artoraCard()
                ArtoraSectionHeading(title: tr("Achievements", "Επιτεύγματα"))
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 95), spacing: 10)], spacing: 10) {
                    ForEach(milestones, id: \.self) { count in
                        let unlocked = completed.count >= count
                        VStack(spacing: 8) {
                            Image(systemName: unlocked ? "medal.fill" : "lock").font(.title2).foregroundStyle(unlocked ? ArtoraTheme.gold : ArtoraTheme.muted)
                            Text(String(count)).font(.headline)
                            Text(tr("Lessons", "Μαθήματα")).font(.caption)
                        }.frame(maxWidth: .infinity).artoraCard(featured: unlocked)
                            .accessibilityElement(children: .combine)
                            .accessibilityValue(unlocked ? tr("Unlocked", "Ξεκλειδώθηκε") : tr("Locked", "Κλειδωμένο"))
                    }
                }
                ArtoraSectionHeading(title: tr("Continue learning", "Συνέχισε την εκμάθηση"))
                if let next = LearnerPlan.ordered(LessonCatalog.lessons, completed: progress.completedIDs, interest: LessonCategory(rawValue: interest), level: level).first {
                    NavigationLink { LessonView(lesson: next) } label: {
                        HStack {
                            SketchIllustration(lessonID: next.id, step: next.steps.count - 1).frame(width: 72, height: 72).accessibilityHidden(true)
                            Text(next.title(for: progress.preferredLanguage)).font(.headline)
                            Spacer()
                            Image(systemName: "chevron.right")
                        }.artoraCard(featured: true)
                    }.buttonStyle(.plain)
                } else { Text(tr("All lessons completed!", "Ολοκλήρωσες όλα τα μαθήματα!")).artoraCard() }
                NavigationLink { LearningAcademyView() } label: { Label(tr("Explore academy", "Εξερεύνησε την ακαδημία"), systemImage: "book") }.buttonStyle(.bordered)
                NavigationLink { PersonalAcademyView(greek: greek) } label: { Label(tr("My lessons", "Τα μαθήματά μου"), systemImage: "books.vertical") }.buttonStyle(.bordered)
                DisclosureGroup(tr("Completed lessons", "Ολοκληρωμένα μαθήματα")) {
                    if completed.isEmpty { Text(tr("No completed lessons yet.", "Δεν υπάρχουν ολοκληρωμένα μαθήματα ακόμη.")).font(.caption) }
                    ForEach(completed) { lesson in
                        NavigationLink { LessonView(lesson: lesson) } label: {
                            Label(lesson.title(for: progress.preferredLanguage), systemImage: "checkmark.circle")
                        }.padding(.vertical, 6)
                    }
                }.artoraCard()
                ArtoraSectionHeading(title: tr("Settings", "Ρυθμίσεις"))
                VStack(alignment: .leading, spacing: 16) {
                    Picker(tr("Language", "Γλώσσα"), selection: $progress.preferredLanguage) {
                        ForEach(LearningLanguage.allCases) { Text($0.label).tag($0) }
                    }
                    LearnerPreferencesView()
                    NavigationLink { PrivacyOverviewView(greek: greek) } label: { Label(tr("Privacy", "Απόρρητο"), systemImage: "hand.raised") }
                    NavigationLink { PremiumView(greek: greek) } label: { Label("Artora Premium", systemImage: "sparkles") }
                    Button(tr("Show introduction", "Εισαγωγή"), action: showIntroduction)
                }.artoraCard()
            }.padding(ArtoraTheme.Space.page).padding(.bottom, 24).frame(maxWidth: 760).frame(maxWidth: .infinity)
        }.background(ArtoraTheme.paper.ignoresSafeArea()).artoraNavigationSurface()
        .navigationTitle(tr("My journey", "Η πορεία μου"))
        .navigationBarTitleDisplayMode(.inline)
    }
}
