import SwiftUI

struct RootView: View {
    @Environment(MockUserSession.self) private var session
    @Environment(AppearanceSettings.self) private var appearanceSettings
    @State private var isShowingSplash = true
    @State private var isShowingLoginWelcome = false
    @State private var didAppearWithAuthenticatedUser = false

    var body: some View {
        ZStack {
            destinationView

            if isShowingSplash {
                SplashView()
                    .transition(.opacity.combined(with: .scale(scale: 1.03)))
                    .zIndex(1)
            }

            if isShowingLoginWelcome {
                WelcomeTransitionView(user: session.currentUser)
                    .transition(.opacity.combined(with: .scale(scale: 1.02)))
                    .zIndex(2)
            }
        }
        .task {
            guard isShowingSplash else { return }

            try? await Task.sleep(for: .milliseconds(1700))

            withAnimation(.easeInOut(duration: 0.38)) {
                isShowingSplash = false
            }
        }
        .onAppear {
            didAppearWithAuthenticatedUser = session.isAuthenticated
            appearanceSettings.load(for: session.currentUser?.email)
        }
        .onChange(of: session.currentUser?.email) { _, email in
            appearanceSettings.load(for: email)
        }
        .onChange(of: session.isAuthenticated) { _, isAuthenticated in
            if isAuthenticated {
                showLoginWelcomeIfNeeded()
            } else {
                didAppearWithAuthenticatedUser = false
                isShowingLoginWelcome = false
            }
        }
        .preferredColorScheme(appearanceSettings.colorScheme)
        .dynamicTypeSize(appearanceSettings.dynamicTypeSize)
        .tint(AppTheme.ColorToken.primary)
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

    private func showLoginWelcomeIfNeeded() {
        guard didAppearWithAuthenticatedUser == false else { return }

        didAppearWithAuthenticatedUser = true

        withAnimation(.easeInOut(duration: 0.26)) {
            isShowingLoginWelcome = true
        }

        Task {
            try? await Task.sleep(for: .milliseconds(1800))

            withAnimation(.easeInOut(duration: 0.32)) {
                isShowingLoginWelcome = false
            }
        }
    }
}

private struct WelcomeTransitionView: View {
    let user: MockUser?
    @State private var isAnimating = false

    private var firstName: String {
        let name = user?.fullName.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        return name.split(separator: " ").first.map(String.init) ?? "there"
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.primarySoft,
                    Color(uiColor: .systemBackground),
                    AppTheme.ColorToken.success.opacity(0.18)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: AppTheme.Spacing.xLarge) {
                AppLogoMark(size: 106)
                    .scaleEffect(isAnimating ? 1.06 : 0.92)
                    .rotationEffect(.degrees(isAnimating ? 4 : -4))
                    .shadow(color: AppTheme.ColorToken.primary.opacity(0.2), radius: 24, y: 14)

                VStack(spacing: AppTheme.Spacing.small) {
                    Text("Welcome")
                        .font(.largeTitle.bold())
                        .foregroundStyle(.primary)

                    Text("Good to see you, \(firstName).")
                        .font(.title3.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text("Your document wallet is ready.")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                }
                .multilineTextAlignment(.center)
                .opacity(isAnimating ? 1 : 0.6)
                .offset(y: isAnimating ? 0 : 8)
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .onAppear {
            withAnimation(.spring(response: 0.62, dampingFraction: 0.72).repeatCount(2, autoreverses: true)) {
                isAnimating = true
            }
        }
        .accessibilityLabel("Welcome. Good to see you, \(firstName). Your document wallet is ready.")
    }
}

#Preview {
    RootView()
        .environment(MockUserSession(currentUser: .demo, hasCompletedOnboarding: true))
        .environment(MockSubscriptionService())
        .modelContainer(for: WalletDocument.self, inMemory: true)
}
