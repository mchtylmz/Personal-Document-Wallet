import SwiftUI

struct SecuritySettingsView: View {
    @Environment(MockSubscriptionService.self) private var subscriptionService
    @AppStorage("security.pinLockPreviewEnabled") private var pinLockPreviewEnabled = false
    @AppStorage("security.biometricPreviewEnabled") private var biometricPreviewEnabled = false
    @AppStorage("security.localOnlyAcknowledged") private var localOnlyAcknowledged = true

    private var viewModel: SecuritySettingsViewModel {
        SecuritySettingsViewModel(isPro: subscriptionService.state.isPro)
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: AppTheme.Spacing.large) {
                SecurityHeroCard(isPro: subscriptionService.state.isPro)

                SettingsCard(title: "Data protection", subtitle: "Your wallet stays local in this phase.") {
                    SettingsToggleRow(
                        title: "Local-only mode",
                        summary: viewModel.localDataSummary,
                        systemImage: "externaldrive.fill",
                        tint: AppTheme.ColorToken.primary,
                        isOn: $localOnlyAcknowledged
                    )
                }

                SettingsCard(title: "App lock preview", subtitle: viewModel.lockSummary) {
                    SettingsToggleRow(
                        title: "PIN lock",
                        summary: "Preview how a future PIN gate will appear before opening private areas.",
                        systemImage: "lock.square.fill",
                        tint: AppTheme.ColorToken.pro,
                        badgeText: subscriptionService.state.isPro ? "Mock" : "Pro",
                        isLocked: subscriptionService.state.isPro == false,
                        isOn: $pinLockPreviewEnabled
                    )

                    SettingsDivider()

                    SettingsToggleRow(
                        title: "Biometric lock",
                        summary: "Reserved for Face ID or Touch ID through LocalAuthentication later.",
                        systemImage: "faceid",
                        tint: AppTheme.ColorToken.success,
                        badgeText: subscriptionService.state.isPro ? "Mock" : "Pro",
                        isLocked: subscriptionService.state.isPro == false,
                        isOn: $biometricPreviewEnabled
                    )

                    if subscriptionService.state.isPro == false {
                        ProSecurityCallout {
                            subscriptionService.upgradeToPro()
                        }
                    }
                }

                SettingsCard(title: "Future safeguards", subtitle: "Planned features before real sensitive files are stored.") {
                    SecurityPlanningRow(
                        title: "Private files",
                        summary: "Photo/PDF attachments and private storage are placeholders. Avoid importing real sensitive documents during the mock phase.",
                        systemImage: "folder.badge.gearshape",
                        tint: AppTheme.ColorToken.warning,
                        badgeText: "Future"
                    )

                    SettingsDivider()

                    SecurityPlanningRow(
                        title: "Export and backup",
                        summary: "Manual export, secure backup, and cloud restore will be evaluated after local document flows stabilize.",
                        systemImage: "arrow.up.doc.fill",
                        tint: AppTheme.ColorToken.primary,
                        badgeText: "Planned"
                    )
                }
            }
            .padding(.horizontal, AppTheme.Spacing.large)
            .padding(.top, AppTheme.Spacing.medium)
            .padding(.bottom, AppTheme.Spacing.xLarge)
        }
        .background(AppTheme.ColorToken.screenBackground.ignoresSafeArea())
        .navigationTitle("Security")
    }
}

private struct SecurityHeroCard: View {
    let isPro: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.large) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: AppTheme.Spacing.small) {
                    Text("Security center")
                        .font(.title2.weight(.bold))
                        .foregroundStyle(AppTheme.ColorToken.primary)

                    Text("A calm local-first setup today, prepared for PIN, biometric lock, private files, and encrypted sync later.")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.ColorToken.secondaryText)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer()

                Image(systemName: isPro ? "checkmark.shield.fill" : "shield.lefthalf.filled")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.primary)
                    .frame(width: 52, height: 52)
                    .background((isPro ? AppTheme.ColorToken.success : AppTheme.ColorToken.primary).opacity(0.12))
                    .clipShape(RoundedRectangle(cornerRadius: AppTheme.Radius.medium, style: .continuous))
            }

            HStack(spacing: AppTheme.Spacing.small) {
                SecurityStatusPill(title: "Local-first", systemImage: "internaldrive.fill", tint: AppTheme.ColorToken.primary)
                SecurityStatusPill(title: isPro ? "Pro preview" : "$1 Pro locks", systemImage: isPro ? "sparkles" : "lock.fill", tint: isPro ? AppTheme.ColorToken.pro : AppTheme.ColorToken.warning)
            }
        }
        .padding(AppTheme.Spacing.large)
        .background(
            LinearGradient(
                colors: [
                    AppTheme.ColorToken.cardBackground,
                    AppTheme.ColorToken.primarySoft.opacity(0.6),
                    AppTheme.ColorToken.success.opacity(0.08)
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

private struct SettingsCard<Content: View>: View {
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

private struct SettingsToggleRow: View {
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
                        SettingsBadge(text: badgeText, tint: isLocked ? AppTheme.ColorToken.pro : tint)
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

private struct SecurityPlanningRow: View {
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

                    SettingsBadge(text: badgeText, tint: tint)
                }

                Text(summary)
                    .font(.caption)
                    .foregroundStyle(AppTheme.ColorToken.secondaryText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}

private struct ProSecurityCallout: View {
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.Spacing.medium) {
            HStack(spacing: AppTheme.Spacing.small) {
                Image(systemName: "sparkles")
                    .foregroundStyle(AppTheme.ColorToken.pro)

                Text("Unlock security previews")
                    .font(.subheadline.weight(.bold))
                    .foregroundStyle(AppTheme.ColorToken.primary)
            }

            Text("Pro can preview PIN and biometric lock controls while the real secure implementation is prepared.")
                .font(.caption)
                .foregroundStyle(AppTheme.ColorToken.secondaryText)

            Button(action: action) {
                Label("Upgrade to Pro for $1", systemImage: "lock.open.fill")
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

private struct SecurityStatusPill: View {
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

private struct SettingsBadge: View {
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

private struct SettingsDivider: View {
    var body: some View {
        Rectangle()
            .fill(AppTheme.ColorToken.border.opacity(0.7))
            .frame(height: 1)
            .padding(.leading, 52)
    }
}

#Preview {
    NavigationStack {
        SecuritySettingsView()
            .environment(MockSubscriptionService())
    }
}
