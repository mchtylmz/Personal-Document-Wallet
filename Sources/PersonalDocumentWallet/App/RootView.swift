import SwiftUI

struct RootView: View {
    @Environment(MockUserSession.self) private var session
    @State private var isShowingSplash = true

    var body: some View {
        ZStack {
            destinationView

            if isShowingSplash {
                SplashView()
                    .transition(.opacity.combined(with: .scale(scale: 1.03)))
                    .zIndex(1)
            }
        }
        .task {
            guard isShowingSplash else { return }

            try? await Task.sleep(for: .milliseconds(1700))

            withAnimation(.easeInOut(duration: 0.38)) {
                isShowingSplash = false
            }
        }
    }

    @ViewBuilder
    private var destinationView: some View {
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
