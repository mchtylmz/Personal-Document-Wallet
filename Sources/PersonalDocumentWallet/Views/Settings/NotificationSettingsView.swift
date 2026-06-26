import SwiftUI

struct NotificationSettingsView: View {
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @AppStorage("notifications.remind7Days") private var remind7Days = true
    @AppStorage("notifications.remind15Days") private var remind15Days = false
    @AppStorage("notifications.remind30Days") private var remind30Days = false
    @AppStorage("notifications.permissionPreviewEnabled") private var permissionPreviewEnabled = false

    private var viewModel: NotificationSettingsViewModel {
        NotificationSettingsViewModel(isPro: subscriptionService.state.isPro)
    }

    var body: some View {
        Form {
            Section {
                SettingsInfoRow(
                    title: "Notification permission",
                    summary: viewModel.permissionSummary,
                    systemImage: "bell.badge.fill",
                    tint: AppTheme.ColorToken.primary,
                    badgeText: "Mock"
                )

                Toggle("Permission requested placeholder", isOn: $permissionPreviewEnabled)
            } header: {
                Text("Permission")
            }

            Section {
                Toggle("Remind 7 days before", isOn: $remind7Days)

                Toggle("Remind 15 days before", isOn: $remind15Days)
                    .disabled(subscriptionService.state.isPro == false)

                Toggle("Remind 30 days before", isOn: $remind30Days)
                    .disabled(subscriptionService.state.isPro == false)

                SettingsInfoRow(
                    title: "Reminder windows",
                    summary: viewModel.reminderSummary,
                    systemImage: "calendar.badge.clock",
                    tint: subscriptionService.state.isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.pro,
                    badgeText: subscriptionService.state.isPro ? "Mock" : "Pro"
                )
            } header: {
                Text("Reminder timing")
            } footer: {
                Text("UserNotifications scheduling is planned later. These toggles store local preview preferences only.")
            }

            Section {
                SettingsInfoRow(
                    title: "Free / Pro reminder split",
                    summary: "Free can keep a basic reminder path. More flexible reminder windows are still part of the Free / Pro decision matrix.",
                    systemImage: "slider.horizontal.3",
                    tint: AppTheme.ColorToken.warning,
                    badgeText: "Decision"
                )
            } header: {
                Text("Planning")
            }
        }
        .scrollContentBackground(.hidden)
        .background(AppTheme.ColorToken.screenBackground)
        .navigationTitle("Notifications")
    }
}

#Preview {
    NavigationStack {
        NotificationSettingsView()
            .environment(MockSubscriptionService())
    }
}
