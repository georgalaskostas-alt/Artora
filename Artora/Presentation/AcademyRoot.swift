import SwiftUI

struct AcademyRoot: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.onboarding.v1") private var onboarded = false
    @State private var selectedTab = 0
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(openStudio: { selectedTab = 1 }, openReview: { selectedTab = 2 }).tag(0).tabItem { Label(greek ? "Μαθήματα" : "Learn", systemImage:"book") }
            NavigationStack { StudioView() }.tag(1).tabItem { Label(greek ? "Εργαστήριο" : "Studio", systemImage:"pencil.tip") }
            NavigationStack { PhotoReviewView() }.tag(2).tabItem { Label(greek ? "Έλεγχος" : "Review", systemImage:"viewfinder") }
            NavigationStack { GalleryView() }.tag(3).tabItem { Label(greek ? "Συλλογή" : "Gallery", systemImage: "photo.on.rectangle") }
            NavigationStack {
                List {
                    Section(greek ? "Πρόοδος" : "Progress") {
                        NavigationLink { PersonalAcademyView(greek: greek) } label: { Label(greek ? "Τα μαθήματά μου" : "My lessons", systemImage: "books.vertical") }
                        VStack(alignment: .leading, spacing: 12) {
                            Text(greek ? "Η εξέλιξή σου" : "Your progress").font(.headline)
                            Text("\(LessonCatalog.lessons.filter { progress.isComplete($0) }.count) / \(LessonCatalog.lessons.count)").font(.largeTitle.bold().monospacedDigit())
                            ProgressView(value:progress.completionRate(for:LessonCatalog.lessons)).tint(ArtoraTheme.accent)
                            Text(greek ? "Ολοκληρωμένα μαθήματα" : "Completed lessons").font(.caption)
                        }.padding(16).frame(maxWidth: .infinity, alignment: .leading).foregroundStyle(ArtoraTheme.ink).background(ArtoraTheme.soft, in: RoundedRectangle(cornerRadius: 20))
                        ForEach(LessonCatalog.lessons.filter { progress.isComplete($0) }) { lesson in
                            Label(lesson.title(for:progress.preferredLanguage),systemImage:"checkmark.circle")
                        }
                    }
                    Section(greek ? "Ρυθμίσεις" : "Settings") {
                        Picker(greek ? "Γλώσσα" : "Language",selection:$progress.preferredLanguage) {
                            ForEach(LearningLanguage.allCases) { Text($0.label).tag($0) }
                        }
                        NavigationLink { PrivacyOverviewView(greek: greek) } label: { Label(greek ? "Απόρρητο" : "Privacy", systemImage: "hand.raised") }
                        NavigationLink { PremiumView(greek: greek) } label: { Label("Artora Premium", systemImage: "sparkles") }
                        LearnerPreferencesView()
                        Button(greek ? "Εισαγωγή" : "Show introduction") { onboarded = false }
                    }
                }.scrollContentBackground(.hidden).background(ArtoraTheme.paper).navigationTitle(greek ? "Η πορεία μου" : "My journey")
            }.tag(4).tabItem { Label(greek ? "Πρόοδος" : "Progress",systemImage:"chart.bar") }
        }
        .tint(ArtoraTheme.accent)
        .fullScreenCover(isPresented: Binding(get:{ !onboarded },set:{ onboarded = !$0 })) {
            PremiumOnboardingView { onboarded = true }
        }
    }
}
