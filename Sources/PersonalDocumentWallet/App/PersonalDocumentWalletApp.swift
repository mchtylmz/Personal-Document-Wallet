import SwiftUI
import SwiftData

@main
struct PersonalDocumentWalletApp: App {
    @State private var session = MockUserSession()
    @State private var subscriptionService = MockSubscriptionService()
    @State private var appearanceSettings = AppearanceSettings()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(session)
                .environment(subscriptionService)
                .environment(appearanceSettings)
                .modelContainer(for: WalletDocument.self)
        }
    }
}
