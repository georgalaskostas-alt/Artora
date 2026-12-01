import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var progress: ProgressStore
    @State private var selectedCategory: LessonCategory?
    @State private var search = ""
    @AppStorage("artora.interest") private var interest = ""
    @AppStorage("artora.level") private var level = 1
    @AppStorage("artora.practiceMinutes") private var minutes = 15
    var openStudio: () -> Void = {}
    var openReview: () -> Void = {}
    private var language: LearningLanguage { progress.preferredLanguage }
    private func tr(_ en: String, _ el: String) -> String { language == .greek ? el : en }
    private var completed: Int { LessonCatalog.lessons.filter { progress.isComplete($0) }.count }
    private var shownLessons: [Lesson] {
        LessonCatalog.lessons.filter { (selectedCategory == nil || $0.category == selectedCategory) && (search.isEmpty || $0.title(for: language).localizedCaseInsensitiveContains(search)) }
    }
    private var next: Lesson? {
        LearnerPlan.ordered(LessonCatalog.lessons, completed: progress.completedIDs, interest: LessonCategory(rawValue: interest), level: level).first
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: ArtoraTheme.Space.large) {
                    header
                    if let next { hero(next) } else {
                        ArtoraSectionHeading(title: tr("Your next masterpiece", "Το επόμενο έργο σου"), subtitle: tr("Revisit a lesson or open your studio.", "Επανάλαβε ένα μάθημα ή άνοιξε το εργαστήριο.")).artoraCard(featured: true)
                    }
                    journey
                    quickActions
                    ArtoraSectionHeading(title: tr("Explore the academy", "Εξερεύνησε την ακαδημία"), subtitle: tr("Seven collections, one creative journey.", "Επτά συλλογές, μία δημιουργική διαδρομή."))
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 12)], spacing: 12) {
                        ForEach(LessonCategory.allCases) { category in
                            categoryTile(category)
                        }
                    }
                    HStack {
                        ArtoraSectionHeading(title: selectedCategory?.name(for: language) ?? tr("All lessons", "Όλα τα μαθήματα"))
                        if selectedCategory != nil {
                            Button(tr("All", "Όλα")) { selectedCategory = nil }
                                .font(.subheadline.weight(.semibold))
                        }
                    }
                    HStack {
                        Image(systemName: "magnifyingglass").foregroundStyle(ArtoraTheme.muted)
                        TextField(tr("Search lessons", "Αναζήτηση μαθημάτων"), text: $search)
                        if !search.isEmpty {
                            Button { search = "" } label: { Image(systemName: "xmark.circle.fill") }
                                .accessibilityLabel(tr("Clear search", "Καθαρισμός αναζήτησης"))
                        }
                    }.artoraCard()
                    if shownLessons.isEmpty {
                        Text(tr("No lessons found", "Δεν βρέθηκαν μαθήματα")).artoraCard()
                    }
                    LazyVStack(spacing: 12) {
                        ForEach(shownLessons) { lesson in
                            NavigationLink(value: lesson) {
                                LessonCard(lesson: lesson, language: language, complete: progress.isComplete(lesson))
                            }.buttonStyle(.plain)
                        }
                    }
                }.padding(ArtoraTheme.Space.page).padding(.bottom, 24).frame(maxWidth: 760)
                    .frame(maxWidth: .infinity)
            }
            .background(ArtoraTheme.paper.ignoresSafeArea())
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: Lesson.self) { LessonView(lesson: $0).toolbar(.visible, for: .navigationBar) }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("ARTORA").font(ArtoraTheme.eyebrow).tracking(5).foregroundStyle(ArtoraTheme.accent)
                Spacer()
                Picker(tr("Language", "Γλώσσα"), selection: $progress.preferredLanguage) {
                    ForEach(LearningLanguage.allCases) { Text($0.label).tag($0) }
                }.labelsHidden().accessibilityLabel(tr("Language", "Γλώσσα"))
            }
            Text(tr("Art begins here.", "Η τέχνη αρχίζει εδώ.")).font(ArtoraTheme.display)
                .foregroundStyle(ArtoraTheme.ink).accessibilityAddTraits(.isHeader)
            Text(tr("A little creativity, every day.", "Λίγη δημιουργικότητα, κάθε μέρα."))
                .foregroundStyle(ArtoraTheme.muted)
        }
    }

    private func hero(_ lesson: Lesson) -> some View {
        NavigationLink(value: lesson) {
            VStack(alignment: .leading, spacing: 14) {
                Text(tr("SELECTED FOR YOU", "ΕΠΙΛΕΓΜΕΝΟ ΓΙΑ ΕΣΕΝΑ")).font(ArtoraTheme.eyebrow).tracking(2)
                    .foregroundStyle(ArtoraTheme.gold)
                SketchIllustration(lessonID: lesson.id, step: lesson.steps.count - 1, teachingStyle: true, showGuides: false, graphite: true, shading: ShadingRenderer.supports(lesson.id))
                    .frame(height: 170).frame(maxWidth: .infinity)
                    .background(ArtoraTheme.paper, in: RoundedRectangle(cornerRadius: ArtoraTheme.Radius.card))
                Text(lesson.title(for: language)).font(ArtoraTheme.heading)
                Text("\(lesson.steps.count) " + tr("steps", "στάδια") + " · \(lesson.durationMinutes) " + tr("min", "λεπτά")).font(.subheadline)
                HStack {
                    Text(tr("Start lesson", "Ξεκίνα το μάθημα")).font(.headline)
                    Spacer()
                    Image(systemName: "arrow.right.circle.fill").font(.title2)
                }
            }.padding(20).frame(maxWidth: .infinity, alignment: .leading)
                .foregroundStyle(.white)
                .background(ArtoraTheme.forest, in: RoundedRectangle(cornerRadius: ArtoraTheme.Radius.hero))
        }.buttonStyle(.plain)
    }

    private var journey: some View {
        NavigationLink {
            LearningAcademyView().toolbar(.visible, for: .navigationBar)
        } label: {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(tr("Your journey", "Η διαδρομή σου")).font(ArtoraTheme.heading)
                    Spacer()
                    Image(systemName: "arrow.up.right").foregroundStyle(ArtoraTheme.accent)
                }
                Text("\(completed)/\(LessonCatalog.lessons.count) " + tr("lessons completed", "ολοκληρωμένα μαθήματα")).font(.subheadline)
                ProgressView(value: progress.completionRate(for: LessonCatalog.lessons)).tint(ArtoraTheme.accent)
                Label("\(minutes) " + tr("min daily goal", "λεπτά ημερήσιος στόχος"), systemImage: "clock")
                    .font(.caption).foregroundStyle(ArtoraTheme.muted)
            }.artoraCard(featured: true)
        }.buttonStyle(.plain)
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 12) {
            ArtoraSectionHeading(title: tr("Create & improve", "Δημιούργησε και εξελίξου"))
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 140), spacing: 12)], spacing: 12) {
                quickAction(tr("Drawing studio", "Εργαστήριο"), subtitle: tr("Draw freely", "Ελεύθερη σχεδίαση"), icon: "pencil.tip", action: openStudio)
                quickAction(tr("Drawing coach", "Βοηθός σχεδίασης"), subtitle: tr("Review a sketch", "Έλεγχος σχεδίου"), icon: "viewfinder", action: openReview)
            }
        }
    }

    private func quickAction(_ title: String, subtitle: String, icon: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon).font(.title2).foregroundStyle(ArtoraTheme.accent)
                Text(title).font(.headline)
                Text(subtitle).font(.caption).foregroundStyle(ArtoraTheme.muted)
            }.artoraCard()
        }.buttonStyle(.plain)
    }

    private func categoryTile(_ category: LessonCategory) -> some View {
        let lessons = LessonCatalog.lessons.filter { $0.category == category }
        return Button {
            selectedCategory = selectedCategory == category ? nil : category
            search = ""
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                if let sample = lessons.first {
                    SketchIllustration(lessonID: sample.id, step: sample.steps.count - 1)
                        .frame(height: 85).frame(maxWidth: .infinity)
                        .background(ArtoraTheme.paper, in: RoundedRectangle(cornerRadius: 12))
                }
                Text(category.name(for: language)).font(.headline)
                Text("\(lessons.count) " + tr("lessons", "μαθήματα")).font(.caption).foregroundStyle(ArtoraTheme.muted)
            }.artoraCard(featured: selectedCategory == category)
        }.buttonStyle(.plain).accessibilityAddTraits(selectedCategory == category ? .isSelected : [])
    }
}

private struct LessonCard: View {
    let lesson: Lesson
    let language: LearningLanguage
    let complete: Bool

    var body: some View {
        HStack(spacing: 15) {
            SketchIllustration(lessonID: lesson.id, step: lesson.steps.count - 1)
                .frame(width: 72, height: 76)
                .foregroundStyle(ArtoraTheme.accent)
                .background(ArtoraTheme.soft, in: RoundedRectangle(cornerRadius: 17))
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 6) {
                Text(lesson.category.name(for: language).uppercased())
                    .font(.system(size: 10, weight: .bold)).tracking(1.2)
                    .foregroundStyle(ArtoraTheme.accent)
                Text(lesson.title(for: language))
                    .font(.headline)
                    .foregroundStyle(ArtoraTheme.ink)
                Text("\(lesson.durationMinutes) min · " + (language == .greek ? "Επίπεδο" : "Level") + " \(lesson.difficulty)")
                    .font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 4)
            Image(systemName: complete ? "checkmark.circle.fill" : "arrow.up.right")
                .foregroundStyle(ArtoraTheme.accent)
        }
        .artoraCard()
        .accessibilityElement(children: .combine)
    }
}
