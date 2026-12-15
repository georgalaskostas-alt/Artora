import SwiftUI

@main
struct ArtoraApp: App {
    @StateObject private var progress = ProgressStore()
    @StateObject private var gallery = GalleryStore()
    @StateObject private var subscriptions = SubscriptionStore()

    var body: some Scene {
        WindowGroup {
            AcademyRoot()
                .preferredColorScheme(.light)
                .environmentObject(progress)
                .environmentObject(gallery)
                .environmentObject(subscriptions)
                .task { await subscriptions.refresh() }
        }
    }
}
