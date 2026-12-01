import SwiftUI

struct LearningAcademyView: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.interest") private var interest = ""
    @AppStorage("artora.level") private var level = 1
    @State private var category: LessonCategory?
    @State private var difficulty = 0
    @State private var favoritesOnly = false
    @State private var search = ""
    private var language: LearningLanguage { progress.preferredLanguage }
    private func tr(_ en: String, _ el: String) -> String { language == .greek ? el : en }
    private var recommended: [Lesson] {
        LearnerPlan.ordered(LessonCatalog.lessons, completed: progress.completedIDs, interest: LessonCategory(rawValue: interest), level: level)
    }
    private var filtered: [Lesson] {
        LessonCatalog.lessons.filter {
            (category == nil || $0.category == category) &&
            (difficulty == 0 || $0.difficulty == difficulty) &&
            (!favoritesOnly || progress.favoriteIDs.contains($0.id)) &&
            (search.isEmpty || $0.title(for: language).localizedCaseInsensitiveContains(search))
        }
    }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                ArtoraSectionHeading(title: tr("Your creative academy", "Η δημιουργική σου ακαδημία"), subtitle: tr("Build confidence, one study at a time.", "Χτίσε αυτοπεποίθηση, ένα σχέδιο τη φορά."))
                VStack(alignment: .leading, spacing: 12) {
                    Text(tr("Your learning path", "Η εκπαιδευτική σου διαδρομή")).font(ArtoraTheme.heading)
                    LearnerPreferencesView()
                    if recommended.isEmpty {
                        Text(tr("All lessons completed. Revisit your favorites.", "Ολοκλήρωσες όλα τα μαθήματα. Επανάλαβε τα αγαπημένα σου."))
                    }
                    ForEach(Array(recommended.prefix(3))) { lesson in lessonRow(lesson) }
                    NavigationLink { CurriculumView() } label: {
                        Label(tr("All chapters and achievements", "Όλα τα κεφάλαια και επιτεύγματα"), systemImage: "books.vertical")
                            .font(.subheadline.weight(.semibold))
                    }
                }.artoraCard(featured: true)
                ArtoraSectionHeading(title: tr("Collections", "Συλλογές"))
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 12)], spacing: 12) {
                    ForEach(LessonCategory.allCases) { item in collection(item) }
                }
                ArtoraSectionHeading(title: tr("Lesson library", "Βιβλιοθήκη μαθημάτων"))
                VStack(alignment: .leading, spacing: 12) {
                    TextField(tr("Search lessons", "Αναζήτηση μαθημάτων"), text: $search)
                        .textFieldStyle(.roundedBorder)
                    Picker(tr("Difficulty", "Δυσκολία"), selection: $difficulty) {
                        Text(tr("All levels", "Όλα τα επίπεδα")).tag(0)
                        ForEach(1...3, id: \.self) { Text(tr("Level ", "Επίπεδο ") + String($0)).tag($0) }
                    }
                    Toggle(tr("Favorites only", "Μόνο αγαπημένα"), isOn: $favoritesOnly)
                    if category != nil {
                        Button(tr("Clear collection filter", "Κατάργηση φίλτρου συλλογής")) { category = nil }
                    }
                    Text("\(filtered.count) " + tr("lessons", "μαθήματα")).font(.caption).foregroundStyle(ArtoraTheme.muted)
                }.artoraCard()
                if filtered.isEmpty {
                    Text(tr("No matching lessons.", "Δεν βρέθηκαν μαθήματα.")).artoraCard()
                }
                LazyVStack(spacing: 10) {
                    ForEach(filtered) { lesson in lessonRow(lesson).artoraCard() }
                }
            }.padding(ArtoraTheme.Space.page).frame(maxWidth: 760).frame(maxWidth: .infinity)
        }.background(ArtoraTheme.paper.ignoresSafeArea())
            .artoraNavigationSurface()
        .navigationTitle(tr("Academy", "Ακαδημία"))
    }
    private func collection(_ item: LessonCategory) -> some View {
        let lessons = LessonCatalog.lessons.filter { $0.category == item }
        let count = lessons.filter { progress.isComplete($0) }.count
        return Button {
            category = category == item ? nil : item
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                if let sample = lessons.first {
                    SketchIllustration(lessonID: sample.id, step: sample.steps.count - 1)
                        .frame(height: 90).frame(maxWidth: .infinity)
                        .background(ArtoraTheme.paper, in: RoundedRectangle(cornerRadius: 12))
                        .accessibilityHidden(true)
                }
                Text(item.name(for: language)).font(.headline)
                ProgressView(value: progress.completionRate(for: lessons)).tint(ArtoraTheme.accent)
                Text("\(count)/\(lessons.count)").font(.caption.monospacedDigit())
            }.artoraCard(featured: category == item)
        }.buttonStyle(.plain).accessibilityAddTraits(category == item ? .isSelected : [])
    }
    private func lessonRow(_ lesson: Lesson) -> some View {
        HStack(spacing: 12) {
            NavigationLink { LessonView(lesson: lesson) } label: {
                HStack(spacing: 10) {
                    SketchIllustration(lessonID: lesson.id, step: lesson.steps.count - 1)
                        .frame(width: 60, height: 64)
                        .background(ArtoraTheme.paper, in: RoundedRectangle(cornerRadius: 12))
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(lesson.title(for: language)).font(.headline)
                        Text("\(lesson.durationMinutes) " + tr("min", "λεπτά") + " · " + tr("Level ", "Επίπεδο ") + String(lesson.difficulty))
                            .font(.caption).foregroundStyle(ArtoraTheme.muted)
                    }
                    Spacer(minLength: 0)
                    if progress.isComplete(lesson) {
                        Image(systemName: "checkmark.circle.fill").foregroundStyle(ArtoraTheme.accent)
                            .accessibilityLabel(tr("Completed", "Ολοκληρώθηκε"))
                    }
                }.foregroundStyle(ArtoraTheme.ink)
            }.buttonStyle(.plain)
            Button { progress.toggleFavorite(lesson) } label: {
                Image(systemName: progress.favoriteIDs.contains(lesson.id) ? "heart.fill" : "heart")
                    .foregroundStyle(ArtoraTheme.accent).frame(width: 44, height: 44)
            }.buttonStyle(.plain)
                .accessibilityLabel(progress.favoriteIDs.contains(lesson.id) ? tr("Remove favorite", "Αφαίρεση αγαπημένου") : tr("Add favorite", "Προσθήκη αγαπημένου"))
        }
    }
}

struct LearnerPreferencesView: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.interest") private var interest = ""
    @AppStorage("artora.level") private var level = 1
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        VStack(alignment:.leading,spacing:12) {
            Picker(greek ? "Εμπειρία" : "Experience",selection:$level) {
                Text(greek ? "Αρχάριος" : "Beginner").tag(1)
                Text(greek ? "Με εμπειρία" : "Some experience").tag(2)
                Text(greek ? "Προχωρημένος" : "Advanced").tag(3)
            }.pickerStyle(.menu)
            Picker(greek ? "Ενδιαφέρον" : "Interest",selection:$interest) {
                Text(greek ? "Όλα" : "All").tag("")
                ForEach(LessonCategory.allCases) { category in Text(category.name(for:progress.preferredLanguage)).tag(category.rawValue) }
            }
        }
    }
}
