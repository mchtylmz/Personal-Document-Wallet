import SwiftUI

struct RootView: View {
    @Environment(MockUserSession.self) private var session

    var body: some View {
        if !session.hasCompletedOnboarding {
            OnboardingView()
        } else if !session.isAuthenticated {
            LoginView()
        } else {
            MainTabView()
        }
    }
}

#Preview {
    RootView()
        .environment(MockUserSession(currentUser: .demo, hasCompletedOnboarding: true))
        .environment(MockSubscriptionService())
        .modelContainer(for: WalletDocument.self, inMemory: true)
}
