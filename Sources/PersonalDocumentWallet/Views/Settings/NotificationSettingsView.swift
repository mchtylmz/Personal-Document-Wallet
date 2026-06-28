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
        ScrollView(showsIndicators: false) {
            VStack(spacing: AppTheme.Spacing.large) {
                ReminderHeroCard(isPro: subscriptionService.state.isPro)

                ReminderSettingsCard(title: "Permission preview", subtitle: viewModel.permissionSummary) {
                    ReminderToggleRow(
                        title: "Permission requested",
                        summary: "Stores a local preview state until UserNotifications is connected.",
                        systemImage: "bell.badge.fill",
                        tint: AppTheme.ColorToken.primary,
                        badgeText: "Mock",
                        isOn: $permissionPreviewEnabled
                    )
                }

                ReminderSettingsCard(title: "Reminder timing", subtitle: viewModel.reminderSummary) {
                    ReminderToggleRow(
                        title: "7 days before",
                        summary: "A simple reminder window suitable for Free users.",
                        systemImage: "calendar",
                        tint: AppTheme.ColorToken.primary,
                        isOn: $remind7Days
                    )

                    ReminderDivider()

                    ReminderToggleRow(
                        title: "15 days before",
                        summary: "Adds more breathing room for travel, insurance, and warranty renewals.",
                        systemImage: "calendar.badge.clock",
                        tint: AppTheme.ColorToken.warning,
                        badgeText: subscriptionService.state.isPro ? "Mock" : "Pro",
                        isLocked: subscriptionService.state.isPro == false,
                        isOn: $remind15Days
                    )

                    ReminderDivider()

                    ReminderToggleRow(
                        title: "30 days before",
                        summary: "Best for passports, visas, and documents that need early action.",
                        systemImage: "calendar.badge.exclamationmark",
                        tint: AppTheme.ColorToken.pro,
                        badgeText: subscriptionService.state.isPro ? "Mock" : "Pro",
                        isLocked: subscriptionService.state.isPro == false,
                        isOn: $remind30Days
                    )

                    if subscriptionService.state.isPro == false {
                        ReminderProCallout {
                            subscriptionService.upgradeToPro()
                        }
                    }
                }

                ReminderSettingsCard(title: "Planning notes", subtitle: "The product can grow from local preview preferences into scheduled reminders.") {
                    ReminderPlanningRow(
                        title: "UserNotifications",
                        summary: "Real permission requests, local scheduling, and notification actions will be implemented after the reminder rules settle.",
                        systemImage: "bell.and.waves.left.and.right.fill",
                        tint: AppTheme.ColorToken.primary,
                        badgeText: "Planned"
                    )

                    ReminderDivider()

                    ReminderPlanningRow(
                        title: "Free / Pro split",
                        summary: "Free keeps essential reminders. Pro can unlock richer timing and future per-document reminder preferences.",
                        systemImage: "slider.horizontal.3",
                        tint: AppTheme.ColorToken.pro,
                        badgeText: "Decision"
                    )
                }
            }
            .padding(.horizontal, AppTheme.Spacing.large)
            .padding(.top, AppTheme.Spacing.medium)
            .padding(.bottom, AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground.ignoresSafeArea())
        .navigationTitle("Notifications")
    }
}

private struct ReminderHeroCard: View {
    let isPro: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text("Reminder center")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text("Choose calm reminder windows now, then connect real local notification scheduling later.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()

                ZStack(alignment: .topTrailing) {
                    Image(systemName: "bell.badge.fill")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.primary)
                        .frame(width: 54, height: 54)
                        .background(AppTheme.ColorToken.primary.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))

                    Circle()
                        .fill(isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.warning)
                        .frame(width: 12, height: 12)
                        .overlay(Circle().stroke(AppTheme.ColorToken.cardBackground, lineWidth: 2))
                }
            }

            HStack(spacing: AppTheme.Spacing.small) {
                ReminderStatusPill(title: "7 day basic", systemImage: "checkmark.circle.fill", tint: AppTheme.ColorToken.success)
                ReminderStatusPill(title: isPro ? "Advanced mock" : "$1 advanced", systemImage: isPro ? "sparkles" : "lock.fill", tint: isPro ? AppTheme.ColorToken.pro : AppTheme.ColorToken.warning)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    AppTheme.ColorToken.primarySoft.opacity(0.55),
                    AppTheme.ColorToken.warning.opacity(0.08)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        }
        .shadow(color: AppTheme.Shadow.cardColor, radius: AppTheme.Shadow.cardRadius, y: AppTheme.Shadow.cardY)
    }
}

private struct ReminderSettingsCard<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                Text(title)
                    .font(.headline.weight(.semibold))
                    .foregroundStyle(AppTheme.ColorToken.primary)

                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            content
        }
        .padding(AppTheme.Spacing.large)
        .background(AppTheme.ColorToken.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.Radius.large, style: .continuous)
                .stroke(AppTheme.ColorToken.border, lineWidth: 1)
        }
        .shadow(color: AppTheme.Shadow.cardColor, radius: AppTheme.Shadow.cardRadius, y: AppTheme.Shadow.cardY)
    }
}

private struct ReminderToggleRow: View {
    let title: String
    let summary: String
    let systemImage: String
    let tint: Color
    var badgeText: String?
    var isLocked = false
    @Binding var isOn: Bool

    var body: some View {
        HStack(alignment: .center, spacing: AppTheme.Spacing.medium) {
            Image(systemName: isLocked ? "lock.fill" : systemImage)
                .font(.headline)
                .foregroundStyle(isLocked ? AppTheme.ColorToken.pro : tint)
                .frame(width: 40, height: 40)
                .background((isLocked ? AppTheme.ColorToken.pro : tint).opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.small, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    if let badgeText {
                        ReminderBadge(text: badgeText, tint: isLocked ? AppTheme.ColorToken.pro : tint)
                    }
                }

                Text(summary)
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Spacer(minLength: AppTheme.Spacing.small)

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(tint)
                .disabled(isLocked)
        }
        .opacity(isLocked ? 0.68 : 1)
        .accessibilityElement(children: .combine)
    }
}

private struct ReminderPlanningRow: View {
    let title: String
    let summary: String
    let systemImage: String
    let tint: Color
    let badgeText: String

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.Spacing.medium) {
            Image(systemName: systemImage)
                .font(.headline)
                .foregroundStyle(tint)
                .frame(width: 40, height: 40)
                .background(tint.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.small, style: .continuous))

            VStack(alignment: .leading, spacing: AppTheme.Spacing.xSmall) {
                HStack(spacing: AppTheme.Spacing.small) {
                    Text(title)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    ReminderBadge(text: badgeText, tint: tint)
                }

                Text(summary)
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct ReminderProCallout: View {
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: "calendar.badge.plus")
                    .foregroundStyle(AppTheme.ColorToken.pro)

                Text("Unlock advanced reminder windows")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
            }

            Text("Pro can preview 15 and 30 day reminders, designed for documents that need earlier action.")
                .font(.caption)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)

            Button(action: action) {
                Label("Upgrade to Pro for $1", systemImage: "sparkles")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.primaryApp)
        }
        .padding(AppTheme.Spacing.medium)
        .background(AppTheme.ColorToken.pro.opacity(0.09))
        .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous)
                .stroke(AppTheme.ColorToken.pro.opacity(0.18), lineWidth: 1)
        }
    }
}

private struct ReminderStatusPill: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.caption.weight(.semibold))
            .foregroundStyle(tint)
            .padding(.horizontal, 10)
            .padding(.vertical, 7)
            .background(tint.opacity(0.1))
            .clipShape(Capsule())
    }
}

private struct ReminderBadge: View {
    let text: String
    let tint: Color

    var body: some View {
        Text(text)
            .font(.caption2.weight(.bold))
            .foregroundStyle(tint)
            .padding(.horizontal, 7)
            .padding(.vertical, 3)
            .background(tint.opacity(0.12))
            .clipShape(Capsule())
    }
}

private struct ReminderDivider: View {
    var body: some View {
        Rectangle()
            .fill(AppTheme.ColorToken.border.opacity(0.7))
            .frame(height: 1)
            .padding(.leading, 52)
    }
}

#Preview {
    NavigationStack {
        NotificationSettingsView()
            .environment(MockSubscriptionService())
    }
}
