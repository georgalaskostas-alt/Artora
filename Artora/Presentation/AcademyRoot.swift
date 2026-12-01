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
                ProgressDashboardView(showIntroduction: { onboarded = false })
            }.tag(4).tabItem { Label(greek ? "Πρόοδος" : "Progress",systemImage:"chart.bar") }
        }
        .tint(ArtoraTheme.accent)
        .fullScreenCover(isPresented: Binding(get:{ !onboarded },set:{ onboarded = !$0 })) {
            PremiumOnboardingView { onboarded = true }
        }
    }
}
