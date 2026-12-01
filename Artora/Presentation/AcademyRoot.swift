import SwiftUI

private enum AcademyTab: Hashable {
    case learn, studio, review, gallery, progress
}

struct AcademyRoot: View {
    @EnvironmentObject private var progress: ProgressStore
    @AppStorage("artora.onboarding.v1") private var onboarded = false
    @State private var selectedTab: AcademyTab = .learn
    private var greek: Bool { progress.preferredLanguage == .greek }
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(openStudio: { selectedTab = .studio }, openReview: { selectedTab = .review })
                .tag(AcademyTab.learn)
                .tabItem { Label(greek ? "Μαθήματα" : "Learn", systemImage: "book") }
            NavigationStack { StudioView() }
                .tag(AcademyTab.studio)
                .tabItem { Label(greek ? "Σχέδιο" : "Studio", systemImage: "pencil.tip") }
            NavigationStack { PhotoReviewView() }
                .tag(AcademyTab.review)
                .tabItem { Label(greek ? "Έλεγχος" : "Review", systemImage: "viewfinder") }
            NavigationStack { GalleryView(openStudio: { selectedTab = .studio }, openReview: { selectedTab = .review }) }
                .tag(AcademyTab.gallery)
                .tabItem { Label(greek ? "Συλλογή" : "Gallery", systemImage: "photo.on.rectangle") }
            NavigationStack {
                ProgressDashboardView(showIntroduction: { onboarded = false })
            }
            .tag(AcademyTab.progress)
            .tabItem { Label(greek ? "Πρόοδος" : "Progress", systemImage: "chart.bar") }
        }
        .tint(ArtoraTheme.forest)
        .fullScreenCover(isPresented: Binding(get: { !onboarded }, set: { onboarded = !$0 })) {
            PremiumOnboardingView { onboarded = true }
        }
    }
}
