import SwiftUI

struct LearningAcademyView: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.interest") private var interest = ""
    @AppStorage("artora.level") private var level = 1
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        List {
            NavigationLink { CurriculumView() } label: { Label(greek ? "Κεφάλαια και αγαπημένα" : "Chapters and favorites", systemImage: "books.vertical") }
            Section(greek ? "Η διαδρομή σου" : "Your path") {
                LearnerPreferencesView()
                ForEach(LearnerPlan.ordered(LessonCatalog.lessons, completed: progress.completedIDs, interest: LessonCategory(rawValue: interest), level: level)) { lesson in
                    NavigationLink { LessonView(lesson: lesson) } label: { row(lesson) }
                }
            }
            ForEach(Array(Set(LessonCatalog.lessons.map(\.difficulty))).sorted(), id: \.self) { difficulty in
                Section((greek ? "Επίπεδο " : "Level ") + String(difficulty)) {
                    ForEach(LessonCatalog.lessons.filter { $0.difficulty == difficulty }) { lesson in
                        NavigationLink { LessonView(lesson: lesson) } label: { row(lesson) }
                    }
                }
            }
        }.scrollContentBackground(.hidden).background(ArtoraTheme.paper).navigationTitle(greek ? "Ακαδημία" : "Academy")
    }
    private func row(_ lesson: Lesson) -> some View {
        HStack {
            SketchIllustration(lessonID: lesson.id, step: lesson.steps.count-1).frame(width:64,height:64).background(ArtoraTheme.soft,in:RoundedRectangle(cornerRadius:12)).accessibilityHidden(true)
            VStack(alignment:.leading) {
                Text(lesson.title(for:progress.preferredLanguage)).font(.headline)
                Text("\(lesson.durationMinutes) min").font(.caption)
            }
            Spacer()
            if progress.isComplete(lesson) { Image(systemName:"checkmark.circle.fill").foregroundStyle(ArtoraTheme.accent).accessibilityLabel(greek ? "Ολοκληρώθηκε" : "Completed") }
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
