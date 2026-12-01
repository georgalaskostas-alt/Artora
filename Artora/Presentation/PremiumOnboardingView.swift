import SwiftUI

struct PremiumOnboardingView: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.interest") private var interest = ""
    @AppStorage("artora.level") private var level = 1
    @AppStorage("artora.practiceMinutes") private var minutes = 15
    @State private var page = 0
    let finish: () -> Void
    private var greek: Bool { progress.preferredLanguage == .greek }
    private func tr(_ en: String, _ el: String) -> String { greek ? el : en }
    private var nextLesson: Lesson? {
        LearnerPlan.ordered(LessonCatalog.lessons, completed: progress.completedIDs,
                            interest: LessonCategory(rawValue: interest), level: level).first
    }

    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Button { page = max(0, page - 1) } label: {
                    Image(systemName: "chevron.left").frame(width: 44, height: 44)
                }.disabled(page == 0).opacity(page == 0 ? 0 : 1)
                    .accessibilityLabel(tr("Back", "Πίσω"))
                Spacer()
                Text("ARTORA").font(ArtoraTheme.eyebrow).tracking(5)
                Spacer()
                Text("\(page + 1)/5").font(.caption.monospacedDigit())
                    .frame(minWidth: 44)
            }
            HStack(spacing: 5) {
                ForEach(0..<5) { index in
                    Capsule().fill(index <= page ? ArtoraTheme.accent : ArtoraTheme.line).frame(height: 4)
                }
            }.accessibilityLabel(tr("Setup progress", "Πρόοδος εισαγωγής"))
                .accessibilityValue("\(page + 1)/5")
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    pageContent
                }.frame(maxWidth: 560, alignment: .leading).padding(.vertical, 16)
            }.defaultScrollAnchor(.top)
                .id(page)
            Button {
                if page < 4 { page += 1 } else { finish() }
            } label: {
                Label(page == 4 ? tr("Begin drawing", "Ξεκίνα να σχεδιάζεις") : tr("Continue", "Συνέχεια"),
                      systemImage: "arrow.right")
            }.buttonStyle(ArtoraPrimaryButtonStyle())
        }
        .padding(ArtoraTheme.Space.page)
        .frame(maxWidth: 640)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .foregroundStyle(ArtoraTheme.ink)
        .background(ArtoraTheme.paper.ignoresSafeArea())
        .interactiveDismissDisabled()
    }

    @ViewBuilder private var pageContent: some View {
        switch page {
        case 0:
            BrandMark().frame(width: 100, height: 100).frame(maxWidth: .infinity)
            SketchIllustration(lessonID: "apple", step: 5, teachingStyle: true, showGuides: false, graphite: true, shading: true)
                .frame(height: 180).artoraCard()
            Text(tr("Every line is a beginning.", "Κάθε γραμμή είναι μια αρχή.")).font(ArtoraTheme.display)
            Text(tr("Learn with paper and pencil, at your own pace.", "Μάθε με χαρτί και μολύβι, στον δικό σου ρυθμό.")).foregroundStyle(ArtoraTheme.muted)
            ForEach(LearningLanguage.allCases) { option in
                choice(option.label, icon: "globe", selected: progress.preferredLanguage == option) { progress.preferredLanguage = option }
            }
        case 1:
            ArtoraSectionHeading(title: tr("Where are you starting?", "Από πού ξεκινάς;"), subtitle: tr("Choose your current drawing experience.", "Επίλεξε το επίπεδο εμπειρίας σου."))
            choice(tr("Beginner", "Αρχάριος"), icon: "pencil", selected: level == 1) { level = 1 }
            choice(tr("Some experience", "Με εμπειρία"), icon: "pencil.and.outline", selected: level == 2) { level = 2 }
            choice(tr("Advanced", "Προχωρημένος"), icon: "paintbrush.pointed", selected: level == 3) { level = 3 }
        case 2:
            ArtoraSectionHeading(title: tr("What inspires you?", "Τι σε εμπνέει;"), subtitle: tr("Choose one interest. You can explore everything later.", "Επίλεξε ένα ενδιαφέρον. Αργότερα μπορείς να εξερευνήσεις τα πάντα."))
            choice(tr("Everything", "Όλα"), icon: "sparkles", selected: interest.isEmpty) { interest = "" }
            ForEach(LessonCategory.allCases) { category in
                choice(category.name(for: progress.preferredLanguage), icon: "pencil.tip", selected: interest == category.rawValue) { interest = category.rawValue }
            }
        case 3:
            ArtoraSectionHeading(title: tr("Make time for art", "Βρες χρόνο για την τέχνη"), subtitle: tr("Set a daily practice intention. No reminders are enabled.", "Όρισε έναν καθημερινό στόχο εξάσκησης. Δεν ενεργοποιούνται ειδοποιήσεις."))
            ForEach([5, 15, 30], id: \.self) { value in
                choice("\(value) " + tr("minutes a day", "λεπτά την ημέρα"), icon: "clock", selected: minutes == value) { minutes = value }
            }
        default:
            ArtoraSectionHeading(title: tr("Your journey starts here", "Η διαδρομή σου αρχίζει εδώ"))
            Text("\(LessonCatalog.lessons.count) " + tr("lessons to explore", "μαθήματα για εξερεύνηση"))
            Text("\(minutes) " + tr("minutes of daily practice", "λεπτά καθημερινής εξάσκησης")).foregroundStyle(ArtoraTheme.muted)
            if let lesson = nextLesson {
                VStack(alignment: .leading, spacing: 12) {
                    Text(tr("Recommended first lesson", "Προτεινόμενο πρώτο μάθημα")).font(ArtoraTheme.eyebrow)
                    SketchIllustration(lessonID: lesson.id, step: lesson.steps.count - 1).frame(height: 180)
                    Text(lesson.title(for: progress.preferredLanguage)).font(ArtoraTheme.heading)
                    Text("\(lesson.durationMinutes) " + tr("minutes", "λεπτά")).font(.caption)
                }.artoraCard(featured: true)
            } else {
                Text(tr("Explore your completed lessons or create a new drawing.", "Εξερεύνησε τα ολοκληρωμένα μαθήματα ή δημιούργησε ένα νέο σχέδιο.")).artoraCard()
            }
        }
    }

    private func choice(_ title: String, icon: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: icon).frame(width: 26).foregroundStyle(ArtoraTheme.accent)
                Text(title).font(.body.weight(.medium))
                Spacer()
                Image(systemName: selected ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(selected ? ArtoraTheme.accent : ArtoraTheme.muted)
            }.frame(minHeight: 44).artoraCard(featured: selected)
        }.buttonStyle(.plain)
            .accessibilityAddTraits(selected ? .isSelected : [])
    }
}
