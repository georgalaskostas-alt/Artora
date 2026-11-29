import SwiftUI

struct AcademyRoot: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.onboarding.v1") private var onboarded = false
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        TabView {
            HomeView().tabItem { Label(greek ? "Μαθήματα" : "Learn", systemImage:"book") }
            NavigationStack { StudioView() }.tabItem { Label(greek ? "Εργαστήριο" : "Studio", systemImage:"pencil.tip") }
            NavigationStack { PhotoReviewView() }.tabItem { Label(greek ? "Έλεγχος" : "Review", systemImage:"viewfinder") }
            NavigationStack { GalleryView() }.tabItem { Label(greek ? "Συλλογή" : "Gallery", systemImage: "photo.on.rectangle") }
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
            }.tabItem { Label(greek ? "Πρόοδος" : "Progress",systemImage:"chart.bar") }
        }
        .tint(ArtoraTheme.accent)
        .fullScreenCover(isPresented: Binding(get:{ !onboarded },set:{ onboarded = !$0 })) {
            ScrollView {
            VStack(spacing: 24) {
                BrandMark().frame(width:128,height:128)
                Text("ARTORA").font(.caption.bold()).tracking(6)
                Text(greek ? "Κάθε γραμμή είναι μια αρχή." : "Every line is a beginning.").font(.largeTitle.bold()).multilineTextAlignment(.center)
                Text(greek ? "Χαρτί, μολύβι και λίγα λεπτά κάθε μέρα." : "Paper, pencil, and a few minutes each day.").multilineTextAlignment(.center)
                Picker("Language",selection:$progress.preferredLanguage) { ForEach(LearningLanguage.allCases) { Text($0.label).tag($0) } }.pickerStyle(.segmented)
                LearnerPreferencesView()
                Button { onboarded = true } label: { Text(greek ? "Ξεκινάμε" : "Begin").frame(maxWidth:.infinity).padding(10) }.buttonStyle(.borderedProminent).tint(ArtoraTheme.accent)
            }.padding(30)
            }.background(ArtoraTheme.paper.ignoresSafeArea()).foregroundStyle(ArtoraTheme.ink)
        }
    }
}
