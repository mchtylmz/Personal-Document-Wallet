import SwiftUI

struct ProfilePlaceholderView: View {
    @Environment(MockUserSession.self) private var session
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Environment(RouterPath.self) private var router

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xLarge) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
                    Text(session.currentUser?.fullName ?? "Demo User")
                        .font(.largeTitle.bold())
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text(session.currentUser?.email ?? "demo@example.com")
                        .font(.body)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)

                    PlanBadge(plan: subscriptionService.state.plan)
                }

                VStack(spacing: AppTheme.Spacing.medium) {
                    routeButton("Subscription", systemImage: "crown.fill", route: .subscription)
                    routeButton("Security Settings", systemImage: "lock.circle.fill", route: .securitySettings)
                    routeButton("Notification Settings", systemImage: "bell.badge.fill", route: .notificationSettings)
                    routeButton("About", systemImage: "info.circle.fill", route: .about)
                }
            }
            .padding(AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Profile")
    }

    private func routeButton(_ title: String, systemImage: String, route: AppRoute) -> some View {
        Button {
            router.navigate(to: route)
        } label: {
            HStack {
                Label(title, systemImage: systemImage)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
            }
        }
        .buttonStyle(.secondaryApp)
    }
}
