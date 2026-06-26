import SwiftUI

struct ProfilePlaceholderView: View {
    @Environment(MockUserSession.self) private var session
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @Environment(RouterPath.self) private var router

    var body: some View {
        Form {
            Section {
                profileAccountRow
            }

            Section {
                settingsRow(
                    title: "Subscription",
                    subtitle: subscriptionService.state.plan.rawValue,
                    systemImage: "crown.fill",
                    tint: AppTheme.ColorToken.pro,
                    route: .subscription
                )
                settingsRow(
                    title: "Appearance",
                    subtitle: "Theme, color, font size",
                    systemImage: "paintpalette.fill",
                    tint: AppTheme.ColorToken.primary,
                    route: .appearance
                )
            }

            Section {
                settingsRow(
                    title: "Security Settings",
                    subtitle: "PIN and biometric placeholders",
                    systemImage: "lock.fill",
                    tint: AppTheme.ColorToken.success,
                    route: .securitySettings
                )
                settingsRow(
                    title: "Notification Settings",
                    subtitle: "Reminder preferences",
                    systemImage: "bell.fill",
                    tint: AppTheme.ColorToken.warning,
                    route: .notificationSettings
                )
            }

            Section {
                infoRow(title: "Data Mode", value: "Local", systemImage: "externaldrive.fill", tint: AppTheme.ColorToken.primary)
                infoRow(title: "Session", value: "Mock", systemImage: "checkmark.seal.fill", tint: AppTheme.ColorToken.success)
            }

            Section {
                settingsRow(
                    title: "About",
                    subtitle: AppInfo.displayName,
                    systemImage: "info.circle.fill",
                    tint: Color(uiColor: .systemGray),
                    route: .about
                )
            }

            Section {
                Button(role: .destructive) {
                    session.signOut()
                } label: {
                    Text("Sign Out")
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
        }
        .scrollContentBackground(.visible)
        .navigationTitle("Profile")
    }

    private var profileAccountRow: some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [
                                AppTheme.ColorToken.primary,
                                AppTheme.ColorToken.success.opacity(0.86)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )

                Text(initials)
                    .font(.title2.bold())
                    .foregroundStyle(.white)
            }
            .frame(width: 62, height: 62)

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(session.currentUser?.fullName ?? "Demo User")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(.primary)

                Text(session.currentUser?.email ?? "demo@example.com")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .lineLimit(1)

                Text("\(subscriptionService.state.plan.rawValue) Plan")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(subscriptionService.state.plan.color)
            }

            Spacer()
        }
        .padding(.vertical, AppTheme.Spacing.small)
        .accessibilityElement(children: .combine)
    }

    private func settingsRow(title: String, subtitle: String, systemImage: String, tint: Color, route: AppRoute) -> some View {
        Button {
            router.navigate(to: route)
        } label: {
            HStack(spacing: AppTheme.Spacing.medium) {
                SettingsIcon(systemImage: systemImage, tint: tint)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.body)
                        .foregroundStyle(.primary)

                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .lineLimit(1)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(Color(uiColor: .tertiaryLabel))
            }
        }
        .buttonStyle(.plain)
    }

    private func infoRow(title: String, value: String, systemImage: String, tint: Color) -> some View {
        HStack(spacing: AppTheme.Spacing.medium) {
            SettingsIcon(systemImage: systemImage, tint: tint)

            Text(title)
                .font(.body)

            Spacer()

            Text(value)
                .font(.body)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)
        }
    }

    private var initials: String {
        let name = session.currentUser?.fullName ?? "Demo User"
        let initials = name
            .split(separator: " ")
            .prefix(2)
            .compactMap { $0.first }
            .map(String.init)
            .joined()

        return initials.isEmpty ? "DU" : initials.uppercased()
    }
}

private struct SettingsIcon: View {
    let systemImage: String
    let tint: Color

    var body: some View {
        Image(systemName: systemImage)
            .font(.footnote.weight(.bold))
            .foregroundStyle(.white)
            .frame(width: 30, height: 30)
            .background(tint)
            .clipShape(RoundedRectangle(cornerRadius: 7, style: .continuous))
    }
}
