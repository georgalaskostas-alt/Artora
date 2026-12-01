import SwiftUI

struct CurriculumView: View {
    @EnvironmentObject private var progress: ProgressStore
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        List {
            Section(greek ? "Αγαπημένα" : "Favorites") {
                let favorites = LessonCatalog.lessons.filter { progress.favoriteIDs.contains($0.id) }
                if favorites.isEmpty { Text(greek ? "Δεν έχεις αγαπημένα ακόμη." : "No favorites yet.").foregroundStyle(.secondary) }
                ForEach(favorites) { lesson in
                    NavigationLink { LessonView(lesson: lesson) } label: { Text(lesson.title(for: progress.preferredLanguage)) }
                }
            }
            Section(greek ? "Κεφάλαια" : "Chapters") {
                ForEach(Curriculum.chapters(LessonCatalog.lessons)) { chapter in
                    NavigationLink {
                        List(chapter.lessons) { lesson in
                            HStack {
                                NavigationLink { LessonView(lesson: lesson) } label: { Text(lesson.title(for: progress.preferredLanguage)) }
                                Button { progress.toggleFavorite(lesson) } label: {
                                    Image(systemName: progress.favoriteIDs.contains(lesson.id) ? "heart.fill" : "heart")
                                }.buttonStyle(.borderless).accessibilityLabel(greek ? "Αλλαγή αγαπημένου" : "Toggle favorite")
                            }
                        }.navigationTitle(chapter.category.name(for: progress.preferredLanguage))
                    } label: {
                        VStack(alignment: .leading, spacing: 8) {
                            Label(chapter.category.name(for: progress.preferredLanguage), systemImage: chapter.category.symbol).font(.headline)
                            Text("\(chapter.lessons.count) " + (greek ? "μαθήματα" : "lessons") + " · \(chapter.minutes) min").font(.caption)
                            ProgressView(value: Double(chapter.completed(progress.completedIDs)), total: Double(chapter.lessons.count)).tint(ArtoraTheme.accent)
                        }.padding(.vertical, 8)
                    }
                }
            }
            Section(greek ? "Επιτεύγματα" : "Achievements") {
                ForEach([1,5,10,20,50], id: \.self) { count in
                    Label("\(count) " + (greek ? "ολοκληρωμένα μαθήματα" : "completed lessons"), systemImage: Curriculum.milestones(LessonCatalog.lessons, completed: progress.completedIDs).contains(count) ? "medal.fill" : "lock")
                }
            }
        }.scrollContentBackground(.hidden).background(ArtoraTheme.paper).navigationTitle(greek ? "Εκπαιδευτικά κεφάλαια" : "Curriculum")
    }
}
