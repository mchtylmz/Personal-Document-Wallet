import SwiftUI

struct OnboardingView: View {
    @Environment(MockUserSession.self) private var session

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                    AuthHeroView(
                        title: AppInfo.displayName,
                        subtitle: "Track passports, visas, insurance, warranties, subscriptions, invoices, and contracts in one private mobile wallet.",
                        systemImage: "doc.text.viewfinder"
                    )

                    VStack(spacing: AppTheme.Spacing.medium) {
                        AuthInfoCard(
                            title: "Expiry tracking",
                            message: "See important document dates before they become urgent.",
                            systemImage: "calendar.badge.clock"
                        )
                        AuthInfoCard(
                            title: "Private by design",
                            message: "This phase is local-first with mock login, mock subscription, and demo data.",
                            systemImage: "lock.shield.fill"
                        )
                        AuthInfoCard(
                            title: "Free and Pro ready",
                            message: "The app can show plan limits and Pro locks while final product decisions stay flexible.",
                            systemImage: "crown.fill"
                        )
                    }

                    Button {
                        session.completeOnboarding()
                    } label: {
                        Label("Get Started", systemImage: "arrow.right.circle.fill")
                    }
                    .buttonStyle(.primaryApp)
                }
                .padding(AppTheme.Spacing.xLarge)
            }
            .background(AppTheme.ColorToken.screenBackground)
            .navigationTitle("Welcome")
        }
    }
}

#Preview {
    OnboardingView()
        .environment(MockUserSession())
}
