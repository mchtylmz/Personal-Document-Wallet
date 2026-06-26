import SwiftUI
import SwiftData

@main
struct PersonalDocumentWalletApp: App {
    @State private var session = MockUserSession()
    @State private var subscriptionService = MockSubscriptionService()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(session)
                .environment(subscriptionService)
                .modelContainer(for: WalletDocument.self)
        }
    }
}
